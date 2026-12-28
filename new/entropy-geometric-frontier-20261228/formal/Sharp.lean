import Mathlib.Analysis.SpecialFunctions.BinaryEntropy
import Mathlib.Analysis.Calculus.Deriv.MeanValue
import Mathlib.Algebra.Order.BigOperators.Group.Finset
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-!
Sharp entropy bounds for a finite list of attained records with signed conditional
bias b. The sign of the output may be chosen so that the overall bias is d ≥ 0.
The objective is written in nats until the final normalization.
-/
set_option autoImplicit false
noncomputable section
namespace EntropyFrontier
open Real Set

def G (x : ℝ) := binEntropy ((1 + x) / 2)
def H (x : ℝ) := G x / (1 - x)
def B (x : ℝ) := -log ((1 + x) / 2) / (1 - x) ^ 2

theorem G_even (x : ℝ) : G (-x) = G x := by
  unfold G
  rw [show (1 + -x) / 2 = 1 - (1 + x) / 2 by ring, binEntropy_one_sub]

@[simp] theorem G_one : G 1 = 0 := by norm_num [G]
@[simp] theorem G_zero : G 0 = log 2 := by simp [G, one_div]
@[simp] theorem H_zero : H 0 = log 2 := by simp [H]
@[simp] theorem B_zero : B 0 = log 2 := by simp [B, one_div]

theorem dG {x : ℝ} (hx : x ∈ Ico (0 : ℝ) 1) :
    HasDerivAt G ((log (1 - (1+x)/2) - log ((1+x)/2))/2) x := by
  have hl : HasDerivAt (fun t : ℝ => (1 + t) / 2) (1 / 2) x := by
    simpa using ((hasDerivAt_id x).const_add 1).div_const 2
  have hb := hasDerivAt_binEntropy
    (show (1 + x)/2 ≠ 0 by linarith [hx.1]) (by linarith [hx.2])
  exact (hb.comp x hl).congr_deriv (by ring)

theorem dH {x : ℝ} (hx : x ∈ Ico (0 : ℝ) 1) : HasDerivAt H (B x) x := by
  have hd : HasDerivAt (fun t : ℝ => 1 - t) (-1) x := by
    simpa using (hasDerivAt_id x).const_sub 1
  refine ((dG hx).div hd (by dsimp; linarith [hx.2])).congr_deriv ?_
  simp only [B, G, binEntropy, log_inv]
  ring

theorem dB {x : ℝ} (hx : x ∈ Ico (0 : ℝ) 1) :
    HasDerivAt B ((-(1-x)/(1+x) - 2 * log ((1+x)/2)) / (1-x)^3) x := by
  have hl : HasDerivAt (fun t : ℝ => (1 + t) / 2) (1 / 2) x := by
    simpa using ((hasDerivAt_id x).const_add 1).div_const 2
  have hd : HasDerivAt (fun t : ℝ => 1 - t) (-1) x := by
    simpa using (hasDerivAt_id x).const_sub 1
  have hm : 1 - x ≠ 0 := by linarith [hx.2]
  have hp : 1 + x ≠ 0 := by linarith [hx.1]
  have hn := (hl.log (by dsimp; linarith [hx.1])).neg
  refine (hn.div (hd.pow 2) (pow_ne_zero 2 hm)).congr_deriv ?_
  dsimp
  field_simp

theorem B_strict : StrictMonoOn B (Ico 0 1) := by
  apply strictMonoOn_of_deriv_pos (convex_Ico 0 1) (fun _ hx => (dB hx).continuousAt.continuousWithinAt)
  intro x hx'
  have hx : x ∈ Ico (0 : ℝ) 1 := interior_subset hx'
  rw [(dB hx).deriv]
  have hl := log_lt_sub_one_of_pos
    (show 0 < (1+x)/2 by linarith [hx.1]) (by linarith [hx.2])
  have hb : -(1-x) ≤ -(1-x)/(1+x) := by
    rw [le_div_iff₀ (by linarith [hx.1] : 0 < 1 + x)]
    nlinarith [hx.1, hx.2]
  exact div_pos (by linarith) (pow_pos (sub_pos.mpr hx.2) 3)

private theorem secant {u v : ℝ} (hu : u ∈ Ico (0 : ℝ) 1)
    (hv : v ∈ Ico (0 : ℝ) 1) (huv : u < v) :
    B u * (v - u) < H v - H u ∧ H v - H u < B v * (v - u) := by
  have hd : ∀ t ∈ Icc u v, HasDerivAt H (B t) t :=
    fun _ ht => dH ⟨hu.1.trans ht.1, ht.2.trans_lt hv.2⟩
  obtain ⟨c, hc, he⟩ := exists_hasDerivAt_eq_slope H B huv
    (fun t ht => (hd t ht).continuousAt.continuousWithinAt)
    (fun t ht => hd t (Ioo_subset_Icc_self ht))
  have hc' : c ∈ Ico (0 : ℝ) 1 := ⟨hu.1.trans hc.1.le, hc.2.trans hv.2⟩
  rw [← lt_div_iff₀ (sub_pos.mpr huv), ← div_lt_iff₀ (sub_pos.mpr huv), ← he]
  exact ⟨B_strict hu hc' hc.1, B_strict hc' hv hc.2⟩

theorem tangent {a x : ℝ} (ha : a ∈ Ico (0 : ℝ) 1)
    (hx : x ∈ Ico (0 : ℝ) 1) (hne : x ≠ a) :
    H a + B a * (x - a) < H x := by
  rcases lt_or_gt_of_ne hne with h | h
  · linarith [(secant hx ha h).2]
  · linarith [(secant ha hx h).1]

/-- Strict version of the inequality in v6 UnreadEntropy.vn_deficit_le. -/
theorem baseline (x : ℝ) (hx : x ∈ Icc (-1 : ℝ) 1) :
    (1 - x ^ 2) * log 2 ≤ G x ∧
    ((1 - x ^ 2) * log 2 = G x ↔ x = -1 ∨ x = 0 ∨ x = 1) := by
  by_cases h : x = -1 ∨ x = 0 ∨ x = 1
  · rcases h with rfl | rfl | rfl <;> simp [G_even]
  have hu : |x| < 1 := abs_lt.mpr
    ⟨lt_of_le_of_ne hx.1 (fun e => h (.inl e.symm)),
     lt_of_le_of_ne hx.2 (fun e => h (.inr (.inr e)))⟩
  have ht := tangent (a := 0) (x := |x|) ⟨le_rfl, by norm_num⟩
    ⟨abs_nonneg x, hu⟩ (abs_ne_zero.mpr (fun e => h (.inr (.inl e))))
  rw [H_zero, B_zero, sub_zero, H, lt_div_iff₀ (sub_pos.mpr hu)] at ht
  have he : G |x| = G x := by
    rcases le_or_gt 0 x with p | p
    · rw [abs_of_nonneg p]
    · rw [abs_of_neg p, G_even]
  rw [he] at ht
  have hs : (1 - x ^ 2) * log 2 < G x := by
    rw [← sq_abs x]
    linarith
  exact ⟨hs.le, iff_of_false hs.ne h⟩

/-- Support extends to negative observations even though H itself is not convex there. -/
theorem support {a x : ℝ} (ha : 0 < a) (ha1 : a < 1)
    (hx : x ∈ Icc (-1 : ℝ) 1) :
    (1 - x) * (H a + B a * (x - a)) ≤ G x ∧
    ((1 - x) * (H a + B a * (x - a)) = G x ↔ x = a ∨ x = 1) := by
  by_cases h : x = a ∨ x = 1
  · rcases h with rfl | rfl
    · simp [H, mul_div_cancel₀ _ (sub_ne_zero.mpr ha1.ne')]
    · simp
  have hx1 := lt_of_le_of_ne hx.2 (fun e => h (.inr e))
  have ha' : a ∈ Ico (0 : ℝ) 1 := ⟨ha.le, ha1⟩
  suffices hs : (1-x) * (H a + B a * (x-a)) < G x from
    ⟨hs.le, iff_of_false hs.ne h⟩
  rcases le_or_gt 0 x with h0 | h0
  · have ht := tangent ha' ⟨h0, hx1⟩ (fun e => h (.inl e))
    rw [H, H, lt_div_iff₀ (sub_pos.mpr hx1), mul_comm] at ht
    exact ht
  · have hz : (0 : ℝ) ∈ Ico (0 : ℝ) 1 := ⟨le_rfl, by norm_num⟩
    have ht := tangent ha' hz ha.ne
    have hb := B_strict hz ha' ha
    rw [H_zero] at ht
    rw [B_zero] at hb
    have he : H a + B a * (x-a) < (1+x) * log 2 := by
      linarith [mul_lt_mul_of_neg_right hb h0]
    apply lt_of_lt_of_le _ (baseline x hx).1
    rw [show (1 - x^2) * log 2 = (1 - x) * ((1+x) * log 2) by ring]
    exact mul_lt_mul_of_pos_left he (sub_pos.mpr hx1)

variable {ι : Type*} [Fintype ι] {w b : ι → ℝ} {d q : ℝ}

/-- Only attained labels are indexed. No independence or uniform sampling condition. -/
structure Law (w b : ι → ℝ) (d q : ℝ) : Prop where
  pos : ∀ i, 0 < w i
  range : ∀ i, b i ∈ Icc (-1 : ℝ) 1
  mass : ∑ i, w i = 1
  first : ∑ i, w i * b i = d
  second : ∑ i, w i * b i ^ 2 = q

def bits (w b : ι → ℝ) := (∑ i, w i * G (b i)) / log 2

private theorem lowerSum (p : Law w b d q) {f : ℝ → ℝ} {E : ℝ → Prop}
    {v : ℝ} (hs : ∑ i, w i * f (b i) = v * log 2)
    (h : ∀ x ∈ Icc (-1 : ℝ) 1, f x ≤ G x ∧ (f x = G x ↔ E x)) :
    v ≤ bits w b ∧ (v = bits w b ↔ ∀ i, E (b i)) := by
  have hl : 0 < log 2 := log_pos (by norm_num)
  have hw : ∀ i ∈ Finset.univ, w i * f (b i) ≤ w i * G (b i) :=
    fun i _ => mul_le_mul_of_nonneg_left (h _ (p.range i)).1 (p.pos i).le
  rw [bits, le_div_iff₀ hl, eq_div_iff hl.ne', ← hs, Finset.sum_eq_sum_iff_of_le hw]
  refine ⟨Finset.sum_le_sum hw, ?_⟩
  simp only [Finset.mem_univ, forall_true_left]
  exact forall_congr' fun i =>
    (mul_right_inj' (p.pos i).ne').trans (h _ (p.range i)).2

theorem floorFlat (p : Law w b d q) :
    1 - q ≤ bits w b ∧
    (1 - q = bits w b ↔ ∀ i, b i = -1 ∨ b i = 0 ∨ b i = 1) := by
  refine lowerSum p (f := fun x => (1 - x^2) * log 2)
    (E := fun x => x = -1 ∨ x = 0 ∨ x = 1) ?_ baseline
  rw [← p.second, ← p.mass, ← Finset.sum_sub_distrib, Finset.sum_mul]
  apply Finset.sum_congr rfl
  intro i _
  rw [p.mass]
  ring

def tilt (d q : ℝ) := (d - q) / (1 - d)

theorem tilt_range (h : d ^ 2 ≤ q) (hlt : q < d) :
    0 < tilt d q ∧ tilt d q ≤ d ∧ d < 1 := by
  have hd : d < 1 := by nlinarith
  unfold tilt
  refine ⟨div_pos (by linarith) (by linarith), ?_, hd⟩
  rw [div_le_iff₀ (by linarith : 0 < 1 - d)]
  nlinarith

theorem floorTilt (p : Law w b d q) (h : d ^ 2 ≤ q) (hlt : q < d) :
    (1 - d) * H (tilt d q) / log 2 ≤ bits w b ∧
    ((1 - d) * H (tilt d q) / log 2 = bits w b ↔
     ∀ i, b i = tilt d q ∨ b i = 1) := by
  obtain ⟨ha, had, hd⟩ := tilt_range h hlt
  let a := tilt d q
  refine lowerSum p (f := fun x => (1-x) * (H a + B a * (x-a)))
    (E := fun x => x = a ∨ x = 1) ?_ (fun _ => support ha (had.trans_lt hd))
  have ha' : d - q = a * (1-d) := by
    dsimp [a, tilt]
    rw [div_mul_cancel₀ _ (sub_ne_zero.mpr hd.ne')]
  calc
    _ = (∑ i, ((w i - w i * b i) * H a +
            ((w i * b i - w i * b i ^ 2) - a * (w i - w i * b i)) * B a)) := by
          apply Finset.sum_congr rfl
          intro i _
          ring
    _ = _ := by
          rw [Finset.sum_add_distrib, ← Finset.sum_mul, ← Finset.sum_mul,
            Finset.sum_sub_distrib, Finset.sum_sub_distrib, Finset.sum_sub_distrib,
            ← Finset.mul_sum, Finset.sum_sub_distrib, p.mass, p.first, p.second, ha',
            div_mul_cancel₀ _ (log_pos (by norm_num : (1 : ℝ) < 2)).ne']
          dsimp [a]
          ring

/-- Weights on (-1,0,1). Labels of zero weight can be deleted. -/
theorem attainFlat (hd : 0 ≤ d) (h : d ≤ q) (hq : q ≤ 1) :
    let u := (q-d)/2
    let v := 1-q
    let t := (q+d)/2
    0 ≤ u ∧ 0 ≤ v ∧ 0 ≤ t ∧ u + v + t = 1 ∧
    -u + t = d ∧ u + t = q ∧
    (u * G (-1) + v * G 0 + t * G 1) / log 2 = 1-q := by
  dsimp
  simp only [G_even, G_one, G_zero, mul_zero, zero_add, add_zero,
    mul_div_cancel_right₀ _ (log_pos (by norm_num : (1 : ℝ) < 2)).ne']
  exact ⟨by linarith, by linarith, by linarith, by ring, by ring, by ring, trivial⟩

/-- Weights on (a,1) with a = (d−q)/(1−d). -/
theorem attainTilt (h : d ^ 2 ≤ q) (hlt : q < d) :
    let a := tilt d q
    let u := (1-d)/(1-a)
    0 < u ∧ 0 ≤ 1-u ∧ u * a + (1-u) = d ∧ u * a^2 + (1-u) = q ∧
    (u * G a + (1-u) * G 1) / log 2 = (1-d) * H a / log 2 := by
  obtain ⟨ha, had, hd⟩ := tilt_range h hlt
  let a := tilt d q
  have h1 : 0 < 1 - a := sub_pos.mpr (had.trans_lt hd)
  have he : (1-d)/(1-a) * (1-a) = 1-d := div_mul_cancel₀ _ h1.ne'
  have he' : a * (1-d) = d-q := div_mul_cancel₀ _ (sub_ne_zero.mpr hd.ne')
  change 0 < (1-d)/(1-a) ∧ _
  refine ⟨div_pos (sub_pos.mpr hd) h1, ?_, ?_, ?_, ?_⟩
  · exact sub_nonneg.mpr ((div_le_one h1).2 (sub_le_sub_left had 1))
  · change (1-d)/(1-a) * a + _ = d
    linarith
  · change (1-d)/(1-a) * a^2 + _ = q
    linarith [congrArg (fun x => a * x) he]
  · simp only [G_one, H, mul_zero, add_zero]
    ring

/-! The dual upper bound. The slope in squared bias is strictly decreasing. -/

def oddsLog (x : ℝ) := log ((1+x)/2) - log (1-(1+x)/2)
def price (x : ℝ) := oddsLog x / (4*x)

theorem dOdds {x : ℝ} (hx : x ∈ Ico (0 : ℝ) 1) :
    HasDerivAt oddsLog (2 / (1-x^2)) x := by
  have hl : HasDerivAt (fun t : ℝ => (1 + t) / 2) (1 / 2) x := by
    simpa using ((hasDerivAt_id x).const_add 1).div_const 2
  have hm : 1 - x ≠ 0 := by linarith [hx.2]
  have hp : 1 + x ≠ 0 := by linarith [hx.1]
  refine ((hl.log (by dsimp; linarith [hx.1])).sub
    ((hl.const_sub 1).log (by dsimp; linarith [hx.2]))).congr_deriv ?_
  rw [show 1-x^2 = (1-x)*(1+x) by ring, show 1-(1+x)/2 = (1-x)/2 by ring]
  field_simp
  ring

private theorem oddsSecant {u v : ℝ} (hu : 0 ≤ u) (hv : v < 1) (huv : u < v) :
    ∃ c ∈ Ioo u v, 2 / (1-c^2) = (oddsLog v - oddsLog u) / (v-u) := by
  have hd : ∀ t ∈ Icc u v, HasDerivAt oddsLog (2 / (1-t^2)) t :=
    fun _ ht => dOdds ⟨hu.trans ht.1, ht.2.trans_lt hv⟩
  exact exists_hasDerivAt_eq_slope oddsLog (fun x => 2 / (1-x^2)) huv
    (fun t ht => (hd t ht).continuousAt.continuousWithinAt)
    (fun t ht => hd t (Ioo_subset_Icc_self ht))

theorem price_strict : StrictMonoOn price (Ioo 0 1) := by
  intro x hx y hy hxy
  obtain ⟨u, hu, eu⟩ := oddsSecant le_rfl hx.2 hx.1
  obtain ⟨v, hv, ev⟩ := oddsSecant hx.1.le hy.2 hxy
  have hlt : 2 / (1 - u^2) < 2 / (1 - v^2) := by
    have huv := hu.2.trans hv.1
    exact div_lt_div_of_pos_left (by norm_num) (by nlinarith [hu.1, hv.2, hy.2])
      (by nlinarith [hu.1])
  rw [eu, ev, show oddsLog 0 = 0 by norm_num [oddsLog], sub_zero, sub_zero,
    div_lt_div_iff₀ hx.1 (sub_pos.mpr hxy)] at hlt
  unfold price
  rw [div_lt_div_iff₀ (by linarith [hx.1]) (by linarith [hy.1])]
  linarith

def objective (a x : ℝ) := G x + price a * x^2

theorem dObjective (a : ℝ) {x : ℝ} (hx : x ∈ Ioo (0 : ℝ) 1) :
    HasDerivAt (objective a) (2*x*(price a - price x)) x := by
  refine ((dG ⟨hx.1.le, hx.2⟩).add ((hasDerivAt_pow 2 x).const_mul (price a))).congr_deriv ?_
  have h : 4*x*price x = oddsLog x := by
    rw [price, mul_div_cancel₀ _ (by linarith [hx.1])]
  simp only [Nat.cast_ofNat, Nat.reduceSub, pow_one]
  unfold oddsLog at h
  linarith

theorem upperObjective {a x : ℝ} (ha : a ∈ Ioo (0 : ℝ) 1)
    (hx : x ∈ Icc (0 : ℝ) 1) (hne : x ≠ a) : objective a x < objective a a := by
  have hc : Continuous (objective a) := by unfold objective G; fun_prop
  rcases lt_or_gt_of_ne hne with h | h
  · have hm : StrictMonoOn (objective a) (Icc 0 a) := by
      apply strictMonoOn_of_deriv_pos (convex_Icc _ _) hc.continuousOn
      rw [interior_Icc]
      intro t ht
      have ht' : t ∈ Ioo (0 : ℝ) 1 := ⟨ht.1, ht.2.trans ha.2⟩
      rw [(dObjective a ht').deriv]
      exact mul_pos (by linarith [ht.1]) (sub_pos.mpr (price_strict ht' ha ht.2))
    exact hm ⟨hx.1, h.le⟩ ⟨ha.1.le, le_rfl⟩ h
  · have hm : StrictAntiOn (objective a) (Icc a 1) := by
      apply strictAntiOn_of_deriv_neg (convex_Icc _ _) hc.continuousOn
      rw [interior_Icc]
      intro t ht
      have ht' : t ∈ Ioo (0 : ℝ) 1 := ⟨ha.1.trans ht.1, ht.2⟩
      rw [(dObjective a ht').deriv]
      exact mul_neg_of_pos_of_neg (by linarith [ht'.1]) (sub_neg.mpr (price_strict ha ht' ht.1))
    exact hm ⟨le_rfl, ha.2.le⟩ ⟨h.le, hx.2⟩ h

theorem upperPoint {a x : ℝ} (ha : a ∈ Ioo (0 : ℝ) 1)
    (hx : x ∈ Icc (-1 : ℝ) 1) :
    objective a x ≤ objective a a ∧ (objective a x = objective a a ↔ |x| = a) := by
  have he : objective a |x| = objective a x := by
    rcases le_or_gt 0 x with h | h
    · rw [abs_of_nonneg h]
    · rw [abs_of_neg h, objective, G_even, neg_sq, objective]
  rw [← he]
  by_cases h : |x| = a
  · simp [h]
  have hs := upperObjective ha ⟨abs_nonneg x, abs_le.mpr hx⟩ h
  exact ⟨hs.le, iff_of_false hs.ne h⟩

theorem upperSum (p : Law w b d q) {a : ℝ} (ha : a ∈ Ioo (0 : ℝ) 1) :
    (∑ i, w i * G (b i)) + price a * q ≤ objective a a ∧
    ((∑ i, w i * G (b i)) + price a * q = objective a a ↔ ∀ i, |b i| = a) := by
  have hw : ∀ i ∈ Finset.univ, w i * objective a (b i) ≤ w i * objective a a :=
    fun i _ => mul_le_mul_of_nonneg_left (upperPoint ha (p.range i)).1 (p.pos i).le
  have he : ∑ i, w i * objective a (b i) = (∑ i, w i * G (b i)) + price a * q := by
    rw [← p.second, Finset.mul_sum, ← Finset.sum_add_distrib]
    apply Finset.sum_congr rfl
    intro i _
    unfold objective
    ring
  have ht : ∑ i, w i * objective a a = objective a a := by
    rw [← Finset.sum_mul, p.mass, one_mul]
  have hs := Finset.sum_le_sum hw
  have hiff := Finset.sum_eq_sum_iff_of_le hw
  rw [he, ht] at hs hiff
  simp only [Finset.mem_univ, forall_true_left] at hiff
  exact ⟨hs, hiff.trans (forall_congr' fun i =>
    (mul_right_inj' (p.pos i).ne').trans (upperPoint ha (p.range i)).2)⟩

private theorem endpoints (p : Law w b d q) {a : ℝ} (he : q = a ^ 2)
    (ha : a = 0 ∨ a = 1) : ∀ i, |b i| = a := by
  have hs : ∑ i, w i * a ^ 2 = q := by rw [← Finset.sum_mul, p.mass, one_mul, he]
  have hpos : ∀ i, 0 ≤ w i := fun i => (p.pos i).le
  have eq : ∀ i ∈ Finset.univ, w i * b i ^ 2 = w i * a ^ 2 := by
    rcases ha with h | h
    · have hw : ∀ i ∈ Finset.univ, w i * a^2 ≤ w i * b i ^ 2 := by
        intro i _
        apply mul_le_mul_of_nonneg_left _ (hpos i)
        rw [h]; simpa using sq_nonneg (b i)
      exact fun i hi => ((Finset.sum_eq_sum_iff_of_le hw).mp (hs.trans p.second.symm) i hi).symm
    · have hw : ∀ i ∈ Finset.univ, w i * b i ^ 2 ≤ w i * a^2 := by
        intro i _
        apply mul_le_mul_of_nonneg_left _ (hpos i)
        rw [h]; nlinarith [(p.range i).1, (p.range i).2]
      exact (Finset.sum_eq_sum_iff_of_le hw).mp (p.second.trans hs.symm)
  intro i
  have hs' := (mul_right_inj' (p.pos i).ne').mp (eq i (Finset.mem_univ i))
  have hn : 0 ≤ a := by rcases ha with rfl | rfl <;> norm_num
  nlinarith [abs_nonneg (b i), sq_abs (b i)]

theorem fixedMagnitude (p : Law w b d q) {a : ℝ} (h : ∀ i, |b i| = a) :
    bits w b = G a / log 2 := by
  have he : ∀ i, G (b i) = G a := by
    intro i
    rw [← h i]
    rcases le_or_gt 0 (b i) with hi | hi
    · rw [abs_of_nonneg hi]
    · rw [abs_of_neg hi, G_even]
  simp_rw [bits, he, ← Finset.sum_mul, p.mass, one_mul]

/-- The historical upper envelope, including the two extremal second moments. -/
theorem ceiling (p : Law w b d q) {a : ℝ} (ha : a ∈ Icc (0 : ℝ) 1) (he : q = a ^ 2) :
    bits w b ≤ G a / log 2 ∧ (bits w b = G a / log 2 ↔ ∀ i, |b i| = a) := by
  by_cases h : a = 0 ∨ a = 1
  · have hf := endpoints p he h
    have hh := fixedMagnitude p hf
    exact ⟨hh.le, iff_of_true hh hf⟩
  have ha' : a ∈ Ioo (0 : ℝ) 1 :=
    ⟨lt_of_le_of_ne ha.1 (fun e => h (.inl e.symm)), lt_of_le_of_ne ha.2 (fun e => h (.inr e))⟩
  have hs := upperSum p ha'
  rw [he, objective, add_le_add_iff_right, add_left_inj] at hs
  have hl : 0 < log 2 := log_pos (by norm_num)
  rw [bits, div_le_div_iff_of_pos_right hl, div_left_inj₀ hl.ne']
  exact hs

/-- a² = (1+d²)/2, r² = 1+d²−q. Both entropies are in bits. -/
theorem equilibrium (p : Law w b d q) {a r : ℝ} (ha : a ∈ Icc (0 : ℝ) 1)
    (hr : r ∈ Icc (0 : ℝ) 1) (he : 2*a^2 = 1+d^2) (ht : r^2+q = 1+d^2) :
    G r / log 2 + bits w b ≤ 2 * (G a / log 2) ∧
    (G r / log 2 + bits w b = 2 * (G a / log 2) ↔ r = a ∧ ∀ i, |b i| = a) := by
  have hl : 0 < log 2 := log_pos (by norm_num)
  by_cases h : a = 1
  · have hq : q ≤ 1 := by
      rw [← p.second]
      calc
        _ ≤ ∑ i, w i := by
          apply Finset.sum_le_sum
          intro i _
          exact mul_le_of_le_one_right (p.pos i).le (by nlinarith [(p.range i).1, (p.range i).2])
        _ = 1 := p.mass
    have er : r = a := by nlinarith [hr.1, hr.2]
    have hf := endpoints (a := a) p (by nlinarith) (.inr h)
    have hh : G r / log 2 + bits w b = 2 * (G a / log 2) := by
      rw [fixedMagnitude p hf, er]; ring
    exact ⟨hh.le, iff_of_true hh ⟨er, hf⟩⟩
  have ha' : a ∈ Ioo (0 : ℝ) 1 := ⟨by nlinarith [ha.1, sq_nonneg d], lt_of_le_of_ne ha.2 h⟩
  obtain ⟨hu, hu'⟩ := upperSum p ha'
  obtain ⟨hv, hv'⟩ := upperPoint (x := r) ha' ⟨by linarith [hr.1], hr.2⟩
  rw [abs_of_nonneg hr.1] at hv'
  unfold objective at hu hu' hv hv'
  rw [bits, ← add_div, ← mul_div_assoc, div_le_div_iff_of_pos_right hl, div_left_inj₀ hl.ne']
  have hs : price a * r^2 + price a * q = 2 * (price a * a^2) := by
    rw [← mul_add, ht, ← he]; ring
  exact ⟨by linarith, fun h' => ⟨hv'.mp (by linarith), hu'.mp (by linarith)⟩,
    fun ⟨er, hf⟩ => by linarith [hv'.mpr er, hu'.mpr hf]⟩

/-- Weights on (-a,a) for q=a². At a=0 the unit mass at zero suffices. -/
theorem attainCeiling {a : ℝ} (ha : 0 < a) (hd : 0 ≤ d) (h : d ≤ a) :
    let u := (a-d)/(2*a)
    0 ≤ u ∧ 0 ≤ 1-u ∧ u * (-a) + (1-u)*a = d ∧
    u * (-a)^2 + (1-u)*a^2 = a^2 ∧
    (u * G (-a) + (1-u) * G a) / log 2 = G a / log 2 := by
  have ht : 0 < 2 * a := by linarith
  refine ⟨div_nonneg (by linarith) ht.le, sub_nonneg.mpr ((div_le_one ht).mpr (by linarith)),
    ?_, ?_, ?_⟩
  · field_simp
    ring
  · ring
  · rw [G_even]
    ring

#print axioms baseline
#print axioms support
#print axioms floorFlat
#print axioms attainFlat
#print axioms floorTilt
#print axioms attainTilt
#print axioms ceiling
#print axioms attainCeiling
#print axioms equilibrium
end EntropyFrontier
