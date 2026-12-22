import Mathlib.Analysis.SpecialFunctions.Log.Base
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
Numerical implications of log-length estimates. All coding-theoretic
hypotheses enter through the explicit inequalities in Lower and Sandwich.
r = 2 is the HGP max law. r = 1 is the additive overhead model.
-/
noncomputable section
open Filter Real
open scoped Topology
namespace Phantom.Exponent

abbrev Seq := ℕ → ℝ
abbrev lg (x : ℝ) := logb 2 x
def cost (r k d : ℝ) := max (r*d) (d+k^2/2)
def frontier (r c : ℝ) := min (1/r) (1-c^2/2)
def scale (r c : ℝ) := min ((1/c^2)/r) (1/c^2-1/2)
def ratio (k n : Seq) : Seq := fun i => k i / √(lg (n i))
def exponent (d n : Seq) : Seq := fun i => lg (d i) / lg (n i)
def perSq (k f : Seq) : Seq := fun i => f i / k i ^ 2

structure Lower (r : ℝ) (k d n e : Seq) : Prop where
  pos : 0 < r
  valid : ∀ᶠ i in atTop, 0 < k i ∧ 1 ≤ d i ∧ 1 < n i
  small : Tendsto (perSq k e) atTop (𝓝 0)
  lo : ∀ᶠ i in atTop, cost r (k i) (lg (d i)) ≤ lg (n i) + e i

structure Sandwich (r : ℝ) (k d n e : Seq) : Prop extends Lower r k d n e where
  hi : ∀ᶠ i in atTop, lg (n i) - e i ≤ cost r (k i) (lg (d i))

variable {r c b : ℝ} {k d n e : Seq}

theorem hgp_cost (k d : ℝ) : cost 2 k d = d + max d (k^2/2) := by
  unfold cost
  rw [two_mul, add_max]

theorem overhead_cost (k d : ℝ) : cost 1 k d = d + k^2/2 := by
  unfold cost
  rw [one_mul, max_eq_right (by nlinarith : d ≤ d + k^2/2)]

theorem general_frontier (c : ℝ) : frontier 1 c = 1 - c^2/2 := by
  unfold frontier
  rw [div_one, min_eq_right (by nlinarith : 1-c^2/2 ≤ 1)]

theorem general_scale (c : ℝ) : scale 1 c = 1/c^2-1/2 := by
  unfold scale
  rw [div_one, min_eq_right (by linarith : 1/c^2-1/2 ≤ 1/c^2)]

theorem hgp_scale_left (hc : 0 < c) (h : c ≤ 1) : scale 2 c = 1/(2*c^2) := by
  have hw : 1 ≤ 1/c^2 := (le_div_iff₀ (by positivity : 0 < c^2)).mpr (by nlinarith)
  rw [scale, min_eq_left (by linarith : (1/c^2)/2 ≤ 1/c^2-1/2)]
  ring

theorem hgp_scale_right (h : 1 ≤ c) : scale 2 c = 1/c^2-1/2 := by
  have hw : 1/c^2 ≤ 1 := (div_le_iff₀ (by nlinarith : 0 < c^2)).mpr (by nlinarith)
  rw [scale, min_eq_right (by linarith : 1/c^2-1/2 ≤ (1/c^2)/2)]

def bound (r x u : ℝ) := min ((1+u)/r) (1+u-x^2/2)

theorem compare {x D N E : ℝ} (hr : 0 < r) (hn : 0 < N) :
    (cost r x D ≤ N+E ↔ D/N ≤ bound r (x / √N) (E/N)) ∧
    (N+E ≤ cost r x D ↔ bound r (x / √N) (E/N) ≤ D/N) := by
  have h1 : (1+E/N)/r = ((N+E)/r)/N := by field_simp
  have h2 : 1+E/N-(x/√N)^2/2 = (N+E-x^2/2)/N := by
    rw [div_pow, Real.sq_sqrt hn.le]
    field_simp
  unfold cost bound
  rw [h1,h2, max_le_iff, le_min_iff, min_le_iff, le_max_iff]
  simp only [div_le_div_iff_of_pos_right hn, le_div_iff₀ hr, div_le_iff₀ hr,
    mul_comm D r, le_sub_iff_add_le, sub_le_iff_le_add, and_self]

theorem error_bound (h : Lower r k d n e) (hc : Tendsto (ratio k n) atTop (𝓝 c)) :
    Tendsto (fun i => e i / lg (n i)) atTop (𝓝 0) := by
  have H := h.small.mul (hc.pow 2)
  rw [zero_mul] at H
  refine H.congr' ?_
  filter_upwards [h.valid] with i hi
  have hn := Real.logb_pos (by norm_num : (1:ℝ) < 2) hi.2.2
  have hk := hi.1
  change e i / k i ^ 2 * (k i / √(lg (n i)))^2 = _
  rw [div_pow,Real.sq_sqrt hn.le]
  field_simp

theorem bound_limit (r : ℝ) {x u : Seq} (hx : Tendsto x atTop (𝓝 c))
    (hu : Tendsto u atTop (𝓝 0)) :
    Tendsto (fun i => bound r (x i) (u i)) atTop (𝓝 (frontier r c)) := by
  have h := (tendsto_const_nhds (x := (1:ℝ))).add hu
  rw [add_zero] at h
  exact (h.div_const r).min (h.sub ((hx.pow 2).div_const 2))

/-- Upper bound for any realized sequence, even when the exponent oscillates. -/
theorem converse (h : Lower r k d n e) (hc : Tendsto (ratio k n) atTop (𝓝 c))
    {b : ℝ} (hb : frontier r c < b) :
    ∀ᶠ i in atTop, exponent d n i < b := by
  have H := bound_limit r hc (error_bound h hc)
  filter_upwards [h.valid,h.lo,H.eventually (gt_mem_nhds hb)] with i hi hl hu
  have hn := Real.logb_pos (by norm_num : (1:ℝ) < 2) hi.2.2
  exact lt_of_le_of_lt ((compare h.pos hn).1.mp hl) hu

theorem fixed_c (h : Sandwich r k d n e) (hc : Tendsto (ratio k n) atTop (𝓝 c)) :
    Tendsto (exponent d n) atTop (𝓝 (frontier r c)) := by
  have he := error_bound h.toLower hc
  have hm := he.neg
  rw [neg_zero] at hm
  apply tendsto_of_tendsto_of_tendsto_of_le_of_le' (bound_limit r hc hm) (bound_limit r hc he)
  · filter_upwards [h.valid,h.hi] with i hi hh
    have hn := Real.logb_pos (by norm_num : (1:ℝ) < 2) hi.2.2
    rw [sub_eq_add_neg] at hh
    have B := (compare h.pos hn).2.mp hh
    rw [neg_div] at B
    exact B
  · filter_upwards [h.valid,h.lo] with i hi hl
    exact (compare h.pos (Real.logb_pos (by norm_num : (1:ℝ) < 2) hi.2.2)).1.mp hl

theorem invert (hr : 0 < r) (c : ℝ) :
    max (r * scale r c) (scale r c + 1/2) = 1/c^2 := by
  unfold scale
  rcases le_total ((1/c^2)/r) (1/c^2-1/2) with h|h
  · rw [min_eq_left h, mul_div_cancel₀ _ hr.ne', max_eq_left (by linarith)]
  · rw [min_eq_right h, sub_add_cancel, max_eq_right]
    rw [mul_comm]
    exact (le_div_iff₀ hr).mp h

theorem length_limit (h : Sandwich r k d n e)
    (hd : Tendsto (perSq k (lg ∘ d)) atTop (𝓝 b)) :
    Tendsto (perSq k (lg ∘ n)) atTop (𝓝 (max (r*b) (b+1/2))) := by
  have H : Tendsto (perSq k (fun i => cost r (k i) (lg (d i)))) atTop
      (𝓝 (max (r*b) (b+1/2))) := by
    refine ((hd.const_mul r).max (hd.add_const (1/2))).congr' ?_
    filter_upwards [h.valid] with i hi
    have hk := hi.1
    change max (r * (lg (d i) / k i ^ 2)) (lg (d i) / k i ^ 2 + 1/2) =
      max (r * lg (d i)) (lg (d i)+k i ^ 2/2) / k i ^ 2
    rw [← max_div_div_right (sq_nonneg _)]
    congr 1 <;> field_simp
  have H₁ := H.sub h.small
  have H₂ := H.add h.small
  rw [sub_zero] at H₁
  rw [add_zero] at H₂
  apply tendsto_of_tendsto_of_tendsto_of_le_of_le' H₁ H₂
  · filter_upwards [h.lo] with i hi
    simp only [perSq,Function.comp_apply,← sub_div]
    exact div_le_div_of_nonneg_right (by linarith) (sq_nonneg _)
  · filter_upwards [h.hi] with i hi
    simp only [perSq,Function.comp_apply,← add_div]
    exact div_le_div_of_nonneg_right (by linarith) (sq_nonneg _)

/-- Choosing the target log-distance per k² forces both limits at once. -/
theorem attainment (h : Sandwich r k d n e) (hc : 0 < c)
    (hd : Tendsto (perSq k (lg ∘ d)) atTop (𝓝 (scale r c))) :
    Tendsto (perSq k (lg ∘ n)) atTop (𝓝 (1/c^2)) ∧
    Tendsto (ratio k n) atTop (𝓝 c) ∧
    Tendsto (exponent d n) atTop (𝓝 (frontier r c)) := by
  have H := length_limit h hd
  rw [invert h.pos] at H
  have Hc : Tendsto (ratio k n) atTop (𝓝 c) := by
    have H' := (H.inv₀ (by positivity)).sqrt
    rw [one_div, inv_inv, Real.sqrt_sq hc.le] at H'
    refine H'.congr' ?_
    filter_upwards [h.valid] with i hi
    change √((lg (n i) / k i ^ 2)⁻¹) = _
    rw [inv_div, Real.sqrt_div (sq_nonneg _), Real.sqrt_sq hi.1.le]
    rfl
  exact ⟨H,Hc,fixed_c h Hc⟩

theorem hgp (h : Sandwich 2 k d n e) (hc : 0 < c)
    (hd : Tendsto (perSq k (lg ∘ d)) atTop (𝓝 (scale 2 c))) :
    Tendsto (ratio k n) atTop (𝓝 c) ∧
    Tendsto (exponent d n) atTop (𝓝 (min (1/2) (1-c^2/2))) :=
  (attainment h hc hd).2

theorem overhead (h : Sandwich 1 k d n e) (hc : 0 < c)
    (hd : Tendsto (perSq k (lg ∘ d)) atTop (𝓝 (1/c^2-1/2))) :
    Tendsto (ratio k n) atTop (𝓝 c) ∧
    Tendsto (exponent d n) atTop (𝓝 (1-c^2/2)) := by
  rw [← general_scale] at hd
  rw [← general_frontier]
  exact (attainment h hc hd).2

/-- Endpoint c = 0 follows when log-distance dominates k². -/
theorem zero_endpoint (h : Sandwich r k d n e)
    (hD : ∀ᶠ i in atTop, 1 < d i)
    (hk : Tendsto (fun i => k i ^ 2 / lg (d i)) atTop (𝓝 0)) :
    Tendsto (ratio k n) atTop (𝓝 0) ∧
    Tendsto (exponent d n) atTop (𝓝 (min (1/r) 1)) := by
  have he : Tendsto (fun i => e i / lg (d i)) atTop (𝓝 0) := by
    have H := h.small.mul hk
    rw [zero_mul] at H
    refine H.congr' ?_
    filter_upwards [h.valid] with i hi
    have hp := hi.1
    change e i / k i ^ 2 * (k i ^ 2 / lg (d i)) = _
    field_simp
  have H : Tendsto (fun i => k i ^ 2 / lg (n i)) atTop (𝓝 0) := by
    have H1 := hk.const_mul 2
    rw [mul_zero] at H1
    apply tendsto_of_tendsto_of_tendsto_of_le_of_le' tendsto_const_nhds H1
    · filter_upwards [h.valid] with i hi
      exact div_nonneg (sq_nonneg _) (Real.logb_pos (by norm_num : (1:ℝ) < 2) hi.2.2).le
    · filter_upwards [h.valid,h.lo,hD,he.eventually
        (gt_mem_nhds (by norm_num : (0:ℝ) < 1/2))] with i hi hL hd hu
      have hn := Real.logb_pos (by norm_num : (1:ℝ) < 2) hi.2.2
      have hdl := Real.logb_pos (by norm_num : (1:ℝ) < 2) hd
      have hh := (div_lt_iff₀ hdl).mp hu
      have hL' := (max_le_iff.mp hL).2
      have hh' : lg (d i) ≤ 2 * lg (n i) := by linarith [sq_nonneg (k i)]
      rw [← mul_div_assoc, div_le_div_iff₀ hn hdl]
      nlinarith [mul_le_mul_of_nonneg_left hh' (sq_nonneg (k i))]
  have Hr := H.sqrt
  rw [Real.sqrt_zero] at Hr
  have Hc : Tendsto (ratio k n) atTop (𝓝 0) := by
    refine Hr.congr' ?_
    filter_upwards [h.valid] with i hi
    rw [Real.sqrt_div (sq_nonneg _),Real.sqrt_sq hi.1.le]
    rfl
  refine ⟨Hc, ?_⟩
  simpa [frontier] using fixed_c h Hc

/-- In the dense-distance regime, the two-block lower bound and the
replicated-flag upper estimate squeeze the leading constant to four. -/
theorem leading_four {K : ℕ → ℕ} {F D N : Seq} {C : ℝ}
    (hk : Tendsto K atTop atTop)
    (hv : ∀ᶠ i in atTop, 1 ≤ F i ∧ 0 < D i)
    (hf : Tendsto (fun i => (K i : ℝ) * F i / D i) atTop (𝓝 0))
    (hl : ∀ᶠ i in atTop,
      D i * ((2 - 2/(2:ℝ)^K i) * D i) +
        (D i - 1) * ((2 - 2/(2:ℝ)^K i) * D i - K i) ≤ N i)
    (hu : ∀ᶠ i in atTop, N i ≤ 4 * D i ^ 2 + C * D i * K i * F i) :
    Tendsto (fun i => N i / D i ^ 2) atTop (𝓝 4) := by
  have hK : Tendsto (fun i => (K i : ℝ) / D i) atTop (𝓝 0) := by
    apply tendsto_of_tendsto_of_tendsto_of_le_of_le' tendsto_const_nhds hf
    · filter_upwards [hv] with i hi
      exact div_nonneg (Nat.cast_nonneg _) hi.2.le
    · filter_upwards [hv] with i hi
      exact div_le_div_of_nonneg_right (le_mul_of_one_le_right (Nat.cast_nonneg _) hi.1) hi.2.le
  have hD : Tendsto (fun i => 1 / D i) atTop (𝓝 0) := by
    apply tendsto_of_tendsto_of_tendsto_of_le_of_le' tendsto_const_nhds hK
    · filter_upwards [hv] with i hi
      exact div_nonneg zero_le_one hi.2.le
    · filter_upwards [hv,hk.eventually (eventually_ge_atTop 1)] with i hi hi'
      exact div_le_div_of_nonneg_right (by exact_mod_cast hi') hi.2.le
  have ht : Tendsto (fun i => 2 - 2 / (2:ℝ)^K i) atTop (𝓝 2) := by
    have ht' := (tendsto_const_nhds (x := (2:ℝ))).div_atTop
      ((tendsto_pow_atTop_atTop_of_one_lt (by norm_num : (1:ℝ) < 2)).comp hk)
    simpa only [sub_zero,Function.comp_def] using ht'.const_sub 2
  have HL := ht.add ((hD.const_sub 1).mul (ht.sub hK))
  have HU := (hf.const_mul C).const_add 4
  norm_num at HL HU
  apply tendsto_of_tendsto_of_tendsto_of_le_of_le' HL HU
  · filter_upwards [hv,hl] with i hi hi'
    have hdi := hi.2
    rw [le_div_iff₀ (by positivity : 0 < D i ^ 2)]
    apply le_trans _ hi'
    field_simp
    ring_nf
    exact le_rfl
  · filter_upwards [hv,hu] with i hi hi'
    have hdi := hi.2
    rw [div_le_iff₀ (by positivity : 0 < D i ^ 2)]
    apply le_trans hi'
    field_simp
    ring_nf
    exact le_rfl

/-- An integer target even at c = √2, where the quadratic exponent vanishes. -/
def target (k : Seq) (b : ℝ) : Seq :=
  fun i => (2:ℝ)^⌈b * k i ^ 2 + k i⌉₊

theorem target_limit (hk : Tendsto k atTop atTop) (hb : 0 ≤ b) :
    Tendsto (target k b) atTop atTop ∧
    Tendsto (perSq k (lg ∘ target k b)) atTop (𝓝 b) := by
  have hv := hk.eventually (eventually_gt_atTop (0:ℝ))
  constructor
  · have h : Tendsto (fun i => b*k i ^ 2 + k i) atTop atTop := by
      apply tendsto_atTop.mpr
      intro B
      filter_upwards [hk.eventually (eventually_ge_atTop B)] with i hi
      exact hi.trans (le_add_of_nonneg_left (mul_nonneg hb (sq_nonneg _)))
    exact (tendsto_pow_atTop_atTop_of_one_lt (by norm_num : (1:ℝ) < 2)).comp
      (tendsto_nat_ceil_atTop.comp h)
  have h1 := (tendsto_const_nhds (x := (1:ℝ))).div_atTop hk
  have h2 := (tendsto_const_nhds (x := (1:ℝ))).div_atTop
    ((tendsto_pow_atTop (by decide : 2 ≠ 0)).comp hk)
  have hu := ((h1.add h2).const_add b)
  simp only [add_zero,Function.comp_apply] at hu
  have eq (i : ℕ) : perSq k (lg ∘ target k b) i =
      (⌈b*k i ^ 2 + k i⌉₊:ℝ) / k i ^ 2 := by
    simp only [perSq, Function.comp_apply, lg, target, Real.logb_pow,
      Real.logb_self_eq_one (by norm_num : (1:ℝ)<2), mul_one]
  apply tendsto_of_tendsto_of_tendsto_of_le_of_le' tendsto_const_nhds hu
  · filter_upwards [hv] with i hi
    rw [eq, le_div_iff₀ (by positivity : 0 < k i ^ 2)]
    exact (le_add_of_nonneg_right hi.le).trans (Nat.le_ceil _)
  · filter_upwards [hv] with i hi
    rw [eq, div_le_iff₀ (by positivity : 0 < k i ^ 2)]
    apply (Nat.ceil_lt_add_one (by positivity : 0 ≤ b*k i ^ 2+k i)).le.trans
    field_simp
    ring_nf
    exact le_rfl

theorem target_attainment (hk : Tendsto k atTop atTop) (hc : 0 < c) (hc' : c ≤ √2)
    (h : Sandwich r k (target k (scale r c)) n e) :
    Tendsto (target k (scale r c)) atTop atTop ∧
    Tendsto (ratio k n) atTop (𝓝 c) ∧
    Tendsto (exponent (target k (scale r c)) n) atTop (𝓝 (frontier r c)) := by
  have hpos := h.pos
  have hsc : 0 ≤ scale r c := by
    apply le_min (by positivity)
    rw [sub_nonneg, le_div_iff₀ (by positivity : 0 < c^2)]
    nlinarith [Real.sq_sqrt (by norm_num : (0:ℝ) ≤ 2)]
  have hs := target_limit hk hsc
  exact ⟨hs.1,(attainment h hc hs.2).2⟩

/-- Exact copied chamber and row counts give C = 8 in leading_four. -/
theorem copy_bound {a F D K : ℝ} (ha : 0 < a) (hF : 0 < F) (hD : 1 ≤ D) (hK : 3 ≤ K) :
    let p := max 3 (⌈a*D/((K-1)*F)⌉₊ : ℝ)
    let Q := p*((K-1)*F) + (K-2)*F/3
    let M := (p-1)*((K-1)*F) + (6*K-11)*F/3
    D*Q + (D-1)*M ≤ 2*a*D^2 + 8*D*K*F := by
  intro p Q M
  have hp : 0 < (K-1)*F := mul_pos (by linarith) hF
  have hD' : 0 < D := by linarith
  have hu : p ≤ 3 + a*D/((K-1)*F) := by
    refine max_le (le_add_of_nonneg_right (by positivity)) ?_
    linarith [Nat.ceil_lt_add_one (by positivity : 0 ≤ a*D/((K-1)*F))]
  have hu' := mul_le_mul_of_nonneg_right hu hp.le
  rw [add_mul,div_mul_cancel₀ _ hp.ne'] at hu'
  have hQ : Q ≤ a*D + 4*K*F := by
    unfold Q
    nlinarith [mul_nonneg (by linarith : 0 ≤ K) hF.le]
  have hM : M ≤ a*D + 4*K*F := by
    unfold M
    nlinarith
  have h₁ := mul_le_mul_of_nonneg_left hQ hD'.le
  have h₂ := mul_le_mul_of_nonneg_left hM (by linarith : 0 ≤ D-1)
  nlinarith [mul_nonneg (by linarith : 0 ≤ K) hF.le]

/-- Exact copied chamber and row counts give C = 8 in leading_four. -/
theorem copy_upper {F D K : ℝ} (hF : 0 < F) (hD : 1 ≤ D) (hK : 3 ≤ K) :
    let p := max 3 (⌈2*D/((K-1)*F)⌉₊ : ℝ)
    let Q := p*((K-1)*F) + (K-2)*F/3
    let M := (p-1)*((K-1)*F) + (6*K-11)*F/3
    D*Q + (D-1)*M ≤ 4*D^2 + 8*D*K*F := by
  simpa only [show (2:ℝ)*2=4 by norm_num] using copy_bound (by norm_num : (0:ℝ)<2) hF hD hK

theorem leading_fixed {a K C : ℝ} {D N : Seq} (hd : Tendsto D atTop atTop)
    (hl : ∀ᶠ i in atTop, D i * (a * D i) + (D i-1)*(a*D i-K) ≤ N i)
    (hu : ∀ᶠ i in atTop, N i ≤ 2*a*D i^2+C*D i) :
    Tendsto (fun i => N i / D i ^ 2) atTop (𝓝 (2*a)) := by
  have hy (b : ℝ) := (tendsto_const_nhds (x := b)).div_atTop hd
  have hv := hd.eventually (eventually_gt_atTop (0:ℝ))
  have H₁ := (((hy 1).const_sub 1).mul ((hy K).const_sub a)).const_add a
  have H₂ := (hy C).const_add (2*a)
  rw [sub_zero, sub_zero, one_mul, ← two_mul] at H₁
  rw [add_zero] at H₂
  apply tendsto_of_tendsto_of_tendsto_of_le_of_le' H₁ H₂
  · filter_upwards [hv,hl] with i hi hi'
    rw [le_div_iff₀ (by positivity : 0 < D i ^ 2)]
    apply le_trans _ hi'
    field_simp
    ring_nf
    exact le_rfl
  · filter_upwards [hv,hu] with i hi hi'
    rw [div_le_iff₀ (by positivity : 0 < D i ^ 2)]
    apply le_trans hi'
    field_simp
    ring_nf
    exact le_rfl

theorem distance_ratio {D N : Seq} (hd : ∀ᶠ i in atTop, 0 < D i)
    (h : Tendsto (fun i => N i / D i ^ 2) atTop (𝓝 4)) :
    Tendsto (fun i => D i / √(N i)) atTop (𝓝 (1/2)) := by
  have hs := (h.inv₀ (by norm_num)).sqrt
  rw [show (4:ℝ)⁻¹=(1/2)^2 by norm_num, sqrt_sq (by norm_num)] at hs
  refine hs.congr' ?_
  filter_upwards [hd] with i hi
  rw [inv_div, sqrt_div (sq_nonneg _),sqrt_sq hi.le]

end Phantom.Exponent
