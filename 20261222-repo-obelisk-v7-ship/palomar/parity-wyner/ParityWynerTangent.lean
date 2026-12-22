module

public import Mathlib.Tactic.IntervalCases
public import Mathlib.Analysis.Complex.ExponentialBounds
public import ParityWyner

/-! The tangent equation, the two branches of the envelope and finite attainment. -/

@[expose] public section

namespace ParityWyner

open Finset Real Set Filter Topology Shannon
  ParityFit

noncomputable section

/-! ## Derivatives -/

theorem hasDerivAt_fN {a : ℝ} (h1 : -1 < a) (h2 : a < 1) : HasDerivAt fN (A a) a := by
  have hp : HasDerivAt (fun a => (1 + a) / 2) (1 / 2) a := by
    simpa using ((hasDerivAt_id a).const_add 1).div_const 2
  have hq : HasDerivAt (fun a => 1 - (1 + a) / 2) (-(1 / 2)) a := by simpa using hp.const_sub 1
  have hpne : (1 + a) / 2 ≠ 0 := by intro h; linarith
  have hqne : 1 - (1 + a) / 2 ≠ 0 := by intro h; linarith
  have h1' := (Real.hasDerivAt_negMulLog hpne).comp a hp
  have h2' := (Real.hasDerivAt_negMulLog hqne).comp a hq
  have hsum := (h1'.add h2').const_sub (Real.log 2)
  have e1 : Real.log ((1 + a) / 2) = Real.log (1 + a) - Real.log 2 :=
    Real.log_div (by linarith) (by norm_num)
  have e2 : Real.log (1 - (1 + a) / 2) = Real.log (1 - a) - Real.log 2 := by
    rw [show 1 - (1 + a) / 2 = (1 - a) / 2 by ring]
    exact Real.log_div (by linarith) (by norm_num)
  unfold fN binEnt A
  convert hsum using 1
  · rfl
  · rw [e1, e2]; ring

theorem hasDerivAt_A {a : ℝ} (h1 : -1 < a) (h2 : a < 1) : HasDerivAt A (1 / (1 - a ^ 2)) a := by
  have l1 : HasDerivAt (fun a => Real.log (1 + a)) (1 / (1 + a)) a := by
    have := ((hasDerivAt_id' a).const_add 1).log (by linarith)
    simpa using this
  have l2 : HasDerivAt (fun a => Real.log (1 - a)) (-1 / (1 - a)) a := by
    have := ((hasDerivAt_id' a).const_sub 1).log (by linarith)
    simpa using this
  have h := (l1.sub l2).div_const 2
  have e1 : 1 + a ≠ 0 := by intro h; linarith
  have e2 : 1 - a ≠ 0 := by intro h; linarith
  have e3 : 1 - a ^ 2 ≠ 0 := by intro h; nlinarith
  exact h.congr_deriv (by field_simp; ring)

theorem A_nonneg {a : ℝ} (h0 : 0 ≤ a) (h2 : a < 1) : 0 ≤ A a := by
  unfold A
  have := Real.log_le_log (by linarith) (show 1 - a ≤ 1 + a by linarith)
  linarith

theorem A_zero : A 0 = 0 := by simp [A]

theorem continuousOn_A : ContinuousOn A (Set.Ioo (-1) 1) := by
  unfold A
  refine ContinuousOn.div_const (ContinuousOn.sub ?_ ?_) 2
  · exact ContinuousOn.log (by fun_prop) (fun x hx => by simp at hx; linarith)
  · exact ContinuousOn.log (by fun_prop) (fun x hx => by simp at hx; linarith)

/-- `Q(a) = a/(1 − a²) − (n − 1) A(a)`. -/
def Q (n : ℕ) (a : ℝ) : ℝ := a / (1 - a ^ 2) - ((n : ℝ) - 1) * A a

theorem hasDerivAt_Q (n : ℕ) {a : ℝ} (h1 : -1 < a) (h2 : a < 1) :
    HasDerivAt (Q n) ((n * a ^ 2 - (n - 2)) / (1 - a ^ 2) ^ 2) a := by
  have hne : 1 - a ^ 2 ≠ 0 := by intro h; nlinarith
  have hd : HasDerivAt (fun a => 1 - a ^ 2) (-(2 * a)) a := by
    simpa using ((hasDerivAt_pow 2 a).const_sub 1)
  have h3 := ((hasDerivAt_id' a).div hd hne).sub ((hasDerivAt_A h1 h2).const_mul ((n : ℝ) - 1))
  exact h3.congr_deriv (by field_simp; ring)

theorem continuousOn_Q (n : ℕ) : ContinuousOn (Q n) (Set.Ioo (-1) 1) := fun _x hx =>
  (hasDerivAt_Q n hx.1 hx.2).continuousAt.continuousWithinAt

theorem Q_zero (n : ℕ) : Q n 0 = 0 := by simp [Q, A_zero]

theorem hasDerivAt_H (n : ℕ) {a : ℝ} (h1 : -1 < a) (h2 : a < 1) : HasDerivAt (H n) (Q n a) a := by
  have h := ((hasDerivAt_id' a).mul (hasDerivAt_A h1 h2)).sub ((hasDerivAt_fN h1 h2).const_mul (n : ℝ))
  have : 1 - a ^ 2 ≠ 0 := by intro h; nlinarith
  exact h.congr_deriv (by unfold Q; field_simp; ring)

theorem continuousOn_H (n : ℕ) : ContinuousOn (H n) (Set.Ioo (-1) 1) := fun _x hx =>
  (hasDerivAt_H n hx.1 hx.2).continuousAt.continuousWithinAt

theorem H_zero (n : ℕ) : H n 0 = 0 := by simp [H, A_zero, fN_zero]

/-- The slope of `g_n` at `aⁿ`: `r(a) = A(a)/a^{n−1}`. -/
def r (n : ℕ) (a : ℝ) : ℝ := A a / a ^ (n - 1)

theorem hasDerivAt_r {n : ℕ} (hn : 0 < n) {a : ℝ} (h0 : 0 < a) (h2 : a < 1) :
    HasDerivAt (r n) (Q n a / a ^ n) a := by
  have hpow := hasDerivAt_pow (n - 1) a
  have hne : a ^ (n - 1) ≠ 0 := pow_ne_zero _ h0.ne'
  have h := (hasDerivAt_A (by linarith) h2).div hpow hne
  refine h.congr_deriv ?_
  unfold Q
  have : 1 - a ^ 2 ≠ 0 := by intro h; nlinarith
  obtain ⟨m, rfl⟩ : ∃ m, n = m + 1 := ⟨n - 1, by omega⟩
  simp only [Nat.add_sub_cancel]
  push_cast
  rcases Nat.eq_zero_or_pos m with rfl | hm
  · simp; field_simp
  · obtain ⟨k, rfl⟩ : ∃ k, m = k + 1 := ⟨m - 1, by omega⟩
    simp only [Nat.add_sub_cancel]
    push_cast
    have : a ^ k ≠ 0 := pow_ne_zero _ h0.ne'
    field_simp
    ring

theorem continuousOn_r {n : ℕ} (hn : 0 < n) : ContinuousOn (r n) (Set.Ioo 0 1) := fun _x hx =>
  (hasDerivAt_r hn hx.1 hx.2).continuousAt.continuousWithinAt

/-! ## Monotonicity from the sign of a derivative, on closed intervals -/

theorem mono_Icc {f f' : ℝ → ℝ} {x y : ℝ} (hf : ContinuousOn f (Set.Icc x y))
    (hd : ∀ t ∈ Set.Ioo x y, HasDerivAt f (f' t) t) (hs : ∀ t ∈ Set.Ioo x y, 0 ≤ f' t) :
    MonotoneOn f (Set.Icc x y) :=
  monotoneOn_of_hasDerivWithinAt_nonneg (convex_Icc x y) hf
    (fun t ht => by rw [interior_Icc] at ht ⊢; exact (hd t ht).hasDerivWithinAt)
    (fun t ht => by rw [interior_Icc] at ht; exact hs t ht)

theorem anti_Icc {f f' : ℝ → ℝ} {x y : ℝ} (hf : ContinuousOn f (Set.Icc x y))
    (hd : ∀ t ∈ Set.Ioo x y, HasDerivAt f (f' t) t) (hs : ∀ t ∈ Set.Ioo x y, f' t ≤ 0) :
    AntitoneOn f (Set.Icc x y) :=
  antitoneOn_of_hasDerivWithinAt_nonpos (convex_Icc x y) hf
    (fun t ht => by rw [interior_Icc] at ht ⊢; exact (hd t ht).hasDerivWithinAt)
    (fun t ht => by rw [interior_Icc] at ht; exact hs t ht)

theorem santi_Icc {f f' : ℝ → ℝ} {x y : ℝ} (hf : ContinuousOn f (Set.Icc x y))
    (hd : ∀ t ∈ Set.Ioo x y, HasDerivAt f (f' t) t) (hs : ∀ t ∈ Set.Ioo x y, f' t < 0) :
    StrictAntiOn f (Set.Icc x y) :=
  strictAntiOn_of_hasDerivWithinAt_neg (convex_Icc x y) hf
    (fun t ht => by rw [interior_Icc] at ht ⊢; exact (hd t ht).hasDerivWithinAt)
    (fun t ht => by rw [interior_Icc] at ht; exact hs t ht)

/-! ## The sign of `Q` -/

/-- `a₁ = √((n − 2)/n)`, where `Q` turns. -/
def a1 (n : ℕ) : ℝ := Real.sqrt (((n : ℝ) - 2) / n)

theorem a1_nonneg (n : ℕ) : 0 ≤ a1 n := Real.sqrt_nonneg _

theorem a1_lt_one {n : ℕ} (hn : 0 < n) : a1 n < 1 := by
  unfold a1
  rw [Real.sqrt_lt' one_pos]
  have : (0 : ℝ) < n := by exact_mod_cast hn
  rw [div_lt_iff₀ this]; linarith

theorem a1_sq {n : ℕ} (hn : 2 ≤ n) : a1 n ^ 2 = ((n : ℝ) - 2) / n := by
  unfold a1
  rw [Real.sq_sqrt]
  have : (2 : ℝ) ≤ n := by exact_mod_cast hn
  exact div_nonneg (by linarith) (by linarith)

theorem Qd_neg {n : ℕ} {t : ℝ} (ht0 : 0 < t) (ht : t < a1 n) :
    (n * t ^ 2 - (n - 2)) / (1 - t ^ 2) ^ 2 < 0 := by
  rcases lt_or_ge n 2 with hn | hn
  · -- `a₁ = 0`
    have : a1 n = 0 := by
      unfold a1; apply Real.sqrt_eq_zero'.mpr
      interval_cases n <;> norm_num
    linarith
  · have hn' : (0 : ℝ) < n := by exact_mod_cast (show 0 < n by omega)
    have hsq : t ^ 2 < ((n : ℝ) - 2) / n := by
      rw [← a1_sq hn]; exact pow_lt_pow_left₀ ht ht0.le two_ne_zero
    rw [lt_div_iff₀ hn'] at hsq
    have hden : 0 < (1 - t ^ 2) ^ 2 := by
      have : t < 1 := ht.trans (a1_lt_one (by omega))
      have : t ^ 2 < 1 := by nlinarith
      positivity
    exact div_neg_of_neg_of_pos (by nlinarith) hden

theorem Qd_nonneg {n : ℕ} {t : ℝ} (ht : a1 n ≤ t) :
    0 ≤ (n * t ^ 2 - (n - 2)) / (1 - t ^ 2) ^ 2 := by
  apply div_nonneg _ (sq_nonneg _)
  rcases lt_or_ge n 2 with hn | hn
  · have : (n : ℝ) ≤ 1 := by exact_mod_cast (show n ≤ 1 by omega)
    nlinarith [sq_nonneg t, (Nat.cast_nonneg n : (0 : ℝ) ≤ n)]
  · have hn' : (0 : ℝ) < n := by exact_mod_cast (show 0 < n by omega)
    have h0 : 0 ≤ a1 n := a1_nonneg n
    have hsq : a1 n ^ 2 ≤ t ^ 2 := pow_le_pow_left₀ h0 ht 2
    rw [a1_sq hn] at hsq
    rw [div_le_iff₀ hn'] at hsq
    nlinarith

theorem Q_neg {n : ℕ} (hn : 0 < n) {a : ℝ} (ha0 : 0 < a) (ha : a ≤ a1 n) : Q n a < 0 := by
  have hlt : a1 n < 1 := a1_lt_one hn
  have hs := santi_Icc (f := Q n) (x := 0) (y := a1 n)
    ((continuousOn_Q n).mono fun t ht => ⟨by linarith [ht.1], by linarith [ht.2]⟩)
    (fun t ht => hasDerivAt_Q n (by linarith [ht.1]) (by linarith [ht.2]))
    (fun t ht => Qd_neg ht.1 ht.2)
  have := hs ⟨le_rfl, a1_nonneg n⟩ ⟨ha0.le, ha⟩ ha0
  rwa [Q_zero] at this

theorem Q_mono {n : ℕ} {x y : ℝ} (hx : a1 n ≤ x) (hxy : x ≤ y) (hy : y < 1) :
    Q n x ≤ Q n y := by
  have h0 := a1_nonneg n
  have hm := mono_Icc (f := Q n) (x := x) (y := y)
    ((continuousOn_Q n).mono fun t ht => ⟨by linarith [ht.1], by linarith [ht.2]⟩)
    (fun t ht => hasDerivAt_Q n (by linarith [ht.1]) (by linarith [ht.2]))
    (fun t ht => Qd_nonneg (by linarith [ht.1]))
  exact hm ⟨le_rfl, hxy⟩ ⟨hxy, le_rfl⟩ hxy

/-- **If `H(b) ≥ 0` then `Q(b) ≥ 0` and `b > a₁`.** -/
theorem Q_nonneg_of_H {n : ℕ} (hn : 0 < n) {b : ℝ} (hb0 : 0 < b) (hb1 : b < 1) (hH : 0 ≤ H n b) :
    0 ≤ Q n b ∧ a1 n < b := by
  have key : ¬ Q n b < 0 := by
    intro hQ
    -- then `Q < 0` on `(0, b]`, so `H` falls strictly on `[0, b]`
    have hneg : ∀ t, 0 < t → t ≤ b → Q n t < 0 := by
      intro t ht0 htb
      rcases le_or_gt t (a1 n) with h | h
      · exact Q_neg hn ht0 h
      · exact lt_of_le_of_lt (Q_mono h.le htb hb1) hQ
    have hs := santi_Icc (f := H n) (x := 0) (y := b)
      ((continuousOn_H n).mono fun t ht => ⟨by linarith [ht.1], by linarith [ht.2]⟩)
      (fun t ht => hasDerivAt_H n (by linarith [ht.1]) (by linarith [ht.2]))
      (fun t ht => hneg t ht.1 ht.2.le)
    have := hs ⟨le_rfl, hb0.le⟩ ⟨hb0.le, le_rfl⟩ hb0
    rw [H_zero] at this
    linarith
  refine ⟨not_lt.mp key, ?_⟩
  by_contra h
  exact key (Q_neg hn hb0 (not_lt.mp h))

/-- **The split**: `Q ≤ 0` on `(0, c]` and `Q ≥ 0` on `[c, 1)` for some `c ≤ b`. -/
theorem split {n : ℕ} (hn : 0 < n) {b : ℝ} (hb0 : 0 < b) (hb1 : b < 1) (hH : 0 ≤ H n b) :
    ∃ c, 0 ≤ c ∧ c ≤ b ∧ (∀ t, 0 < t → t ≤ c → Q n t ≤ 0) ∧ (∀ t, c ≤ t → t < 1 → 0 ≤ Q n t) := by
  obtain ⟨hQb, hab⟩ := Q_nonneg_of_H hn hb0 hb1 hH
  have h0 := a1_nonneg n
  rcases le_or_gt 0 (Q n (a1 n)) with hq | hq
  · refine ⟨a1 n, h0, hab.le, fun t ht0 ht => (Q_neg hn ht0 ht).le,
      fun t ht ht1 => hq.trans (Q_mono le_rfl ht ht1)⟩
  · obtain ⟨c, ⟨hc1, hc2⟩, hc⟩ := intermediate_value_Icc hab.le
      ((continuousOn_Q n).mono fun t ht => ⟨by linarith [ht.1], by linarith [ht.2]⟩)
      ⟨hq.le, hQb⟩
    refine ⟨c, h0.trans hc1, hc2, fun t ht0 ht => ?_, fun t ht ht1 => ?_⟩
    · rcases le_or_gt t (a1 n) with h | h
      · exact (Q_neg hn ht0 h).le
      · calc Q n t ≤ Q n c := Q_mono h.le ht (lt_of_le_of_lt hc2 hb1)
          _ = 0 := hc
    · calc (0 : ℝ) = Q n c := hc.symm
        _ ≤ Q n t := Q_mono hc1 ht ht1

/-! ## The supporting line -/

/-- `D(a) = n f(a) − r(b) aⁿ`. -/
def Dfun (n : ℕ) (b a : ℝ) : ℝ := n * fN a - r n b * a ^ n

theorem continuous_Dfun (n : ℕ) (b : ℝ) : Continuous (Dfun n b) := by
  unfold Dfun fN binEnt; fun_prop

theorem hasDerivAt_Dfun {n : ℕ} (hn : 0 < n) (b : ℝ) {a : ℝ} (h0 : 0 < a) (h1 : a < 1) :
    HasDerivAt (Dfun n b) (n * a ^ (n - 1) * (r n a - r n b)) a := by
  have h := ((hasDerivAt_fN (by linarith) h1).const_mul (n : ℝ)).sub
    ((hasDerivAt_pow n a).const_mul (r n b))
  refine h.congr_deriv ?_
  unfold r
  have : a ^ (n - 1) ≠ 0 := pow_ne_zero _ h0.ne'
  field_simp

theorem Dfun_zero {n : ℕ} (hn : 0 < n) (b : ℝ) : Dfun n b 0 = 0 := by
  simp [Dfun, fN_zero, zero_pow hn.ne']

theorem Dfun_self {n : ℕ} (hn : 0 < n) {b : ℝ} (hb : 0 < b) : Dfun n b b = -H n b := by
  unfold Dfun H r
  obtain ⟨m, rfl⟩ : ∃ m, n = m + 1 := ⟨n - 1, by omega⟩
  simp only [Nat.add_sub_cancel]
  rw [pow_succ]
  have : b ^ m ≠ 0 := pow_ne_zero _ hb.ne'
  field_simp
  push_cast
  ring

/-- **The tangent line of `g_n` at `bⁿ` lies below `g_n` on `[0, 1]`** whenever `H(b) ≥ 0`. -/
theorem supporting {n : ℕ} (hn : 0 < n) {b : ℝ} (hb0 : 0 < b) (hb1 : b < 1) (hH : 0 ≤ H n b) :
    ∀ a, 0 ≤ a → a ≤ 1 → Dfun n b b ≤ Dfun n b a := by
  obtain ⟨c, hc0, hcb, hQneg, hQpos⟩ := split hn hb0 hb1 hH
  have hn' : (0 : ℝ) < n := by exact_mod_cast hn
  -- `r` rises on `[c, 1)` and falls on `(0, c]`
  have rmono : ∀ x y, 0 < x → c ≤ x → x ≤ y → y < 1 → r n x ≤ r n y := by
    intro x y hx0 hcx hxy hy1
    have hm := mono_Icc (f := r n) (x := x) (y := y)
      ((continuousOn_r hn).mono fun t ht => ⟨by linarith [ht.1], by linarith [ht.2]⟩)
      (fun t ht => hasDerivAt_r hn (by linarith [ht.1]) (by linarith [ht.2]))
      (fun t ht => div_nonneg (hQpos t (by linarith [ht.1]) (by linarith [ht.2]))
        (pow_nonneg (by linarith [ht.1]) _))
    exact hm ⟨le_rfl, hxy⟩ ⟨hxy, le_rfl⟩ hxy
  have ranti : ∀ x y, 0 < x → x ≤ y → y ≤ c → r n y ≤ r n x := by
    intro x y hx0 hxy hyc
    have hm := anti_Icc (f := r n) (x := x) (y := y)
      ((continuousOn_r hn).mono fun t ht => ⟨by linarith [ht.1], by linarith [ht.2, hcb]⟩)
      (fun t ht => hasDerivAt_r hn (by linarith [ht.1]) (by linarith [ht.2, hcb]))
      (fun t ht => div_nonpos_of_nonpos_of_nonneg (hQneg t (by linarith [ht.1]) (by linarith [ht.2]))
        (pow_nonneg (by linarith [ht.1]) _))
    exact hm ⟨le_rfl, hxy⟩ ⟨hxy, le_rfl⟩ hxy
  have hD : ∀ x y, 0 ≤ x → x ≤ y → y ≤ 1 → (∀ t ∈ Set.Ioo x y, 0 ≤ r n t - r n b) →
      Dfun n b x ≤ Dfun n b y := by
    intro x y hx hxy hy hs
    have hm := mono_Icc (f := Dfun n b) (x := x) (y := y) (continuous_Dfun n b).continuousOn
      (fun t ht => hasDerivAt_Dfun hn b (by linarith [ht.1]) (by linarith [ht.2]))
      (fun t ht => mul_nonneg (mul_nonneg hn'.le (pow_nonneg (by linarith [ht.1]) _)) (hs t ht))
    exact hm ⟨le_rfl, hxy⟩ ⟨hxy, le_rfl⟩ hxy
  have hD' : ∀ x y, 0 ≤ x → x ≤ y → y ≤ 1 → (∀ t ∈ Set.Ioo x y, r n t - r n b ≤ 0) →
      Dfun n b y ≤ Dfun n b x := by
    intro x y hx hxy hy hs
    have hm := anti_Icc (f := Dfun n b) (x := x) (y := y) (continuous_Dfun n b).continuousOn
      (fun t ht => hasDerivAt_Dfun hn b (by linarith [ht.1]) (by linarith [ht.2]))
      (fun t ht => mul_nonpos_of_nonneg_of_nonpos
        (mul_nonneg hn'.le (pow_nonneg (by linarith [ht.1]) _)) (hs t ht))
    exact hm ⟨le_rfl, hxy⟩ ⟨hxy, le_rfl⟩ hxy
  -- on `[c, b]`: falls to `D(b)`; on `[b, 1]`: rises from `D(b)`
  have onCB : ∀ a, c ≤ a → a ≤ b → Dfun n b b ≤ Dfun n b a := fun a hca hab =>
    hD' a b (hc0.trans hca) hab hb1.le fun t ht =>
      sub_nonpos.mpr (rmono t b (by linarith [ht.1, hc0, hca]) (by linarith [ht.1]) ht.2.le hb1)
  intro a ha0 ha1
  rcases le_or_gt b a with hba | hab
  · exact hD b a hb0.le hba ha1 fun t ht =>
      sub_nonneg.mpr (rmono b t hb0 hcb ht.1.le (by linarith [ht.2]))
  rcases le_or_gt c a with hca | hac
  · exact onCB a hca hab.le
  -- on `[0, c]`
  rcases eq_or_lt_of_le ha0 with rfl | ha0'
  · rw [Dfun_zero hn, Dfun_self hn hb0]; linarith
  rcases le_or_gt (r n b) (r n a) with hra | hra
  · -- `D` rises on `[0, a]`
    have := hD 0 a le_rfl ha0 ha1 fun t ht => sub_nonneg.mpr (hra.trans (ranti t a ht.1 ht.2.le hac.le))
    rw [Dfun_zero hn] at this
    rw [Dfun_self hn hb0]; linarith
  · -- `D` falls on `[a, c]`
    have h1 := hD' a c ha0 hac.le (hcb.trans hb1.le) fun t ht =>
      sub_nonpos.mpr ((ranti a t ha0' ht.1.le ht.2.le).trans hra.le)
    have h2 := onCB c le_rfl hcb
    linarith

/-! ## The explicit form -/

theorem rpow_inv_pow {n : ℕ} (hn : 0 < n) {z : ℝ} (hz : 0 ≤ z) : (z ^ ((1 : ℝ) / n)) ^ n = z := by
  rw [← Real.rpow_natCast, ← Real.rpow_mul hz, one_div, inv_mul_cancel₀ (by exact_mod_cast hn.ne'),
    Real.rpow_one]

theorem pow_rpow_inv {n : ℕ} (hn : 0 < n) {b : ℝ} (hb : 0 ≤ b) : (b ^ n) ^ ((1 : ℝ) / n) = b := by
  rw [← Real.rpow_natCast, ← Real.rpow_mul hb, mul_one_div_cancel (by exact_mod_cast hn.ne'),
    Real.rpow_one]

/-- `g_n(z) − r(b) z ≥ D(b)` on `[0, 1]`, in the variable `z`. -/
theorem minorant {n : ℕ} (hn : 0 < n) {b : ℝ} (hb0 : 0 < b) (hb1 : b < 1) (hH : 0 ≤ H n b) :
    ∀ z, 0 ≤ z → z ≤ 1 → Dfun n b b + r n b * z ≤ g n z := by
  intro z hz0 hz1
  have ha0 : 0 ≤ z ^ ((1 : ℝ) / n) := Real.rpow_nonneg hz0 _
  have ha1 : z ^ ((1 : ℝ) / n) ≤ 1 := Real.rpow_le_one hz0 hz1 (by positivity)
  have := supporting hn hb0 hb1 hH _ ha0 ha1
  unfold Dfun at this
  rw [rpow_inv_pow hn hz0] at this
  unfold g
  rw [abs_of_nonneg hz0]
  unfold Dfun
  linarith

theorem r_nonneg {n : ℕ} {b : ℝ} (hb0 : 0 < b) (hb1 : b < 1) : 0 ≤ r n b :=
  div_nonneg (A_nonneg hb0.le hb1) (pow_nonneg hb0.le _)

/-- **The curved regime**: `C_n(λ) = g_n(λ) − f(λ)` at every `|λ| = bⁿ` with `H(b) ≥ 0`. -/
theorem wyner_curved {n : ℕ} (hn : 0 < n) {b lam : ℝ} (hb0 : 0 < b) (hb1 : b < 1) (hH : 0 ≤ H n b)
    (hl : |lam| = b ^ n) : wyner n lam = g n lam - fN lam := by
  have hle : |lam| ≤ 1 := by rw [hl]; exact pow_le_one₀ hb0.le hb1.le
  refine wyner_support hn (r_nonneg hb0 hb1) (minorant hn hb0 hb1 hH) hle ?_
  rw [hl, ← g_abs, hl]
  unfold g Dfun
  rw [abs_of_nonneg (pow_nonneg hb0.le _), pow_rpow_inv hn hb0.le]
  ring

/-- **The tangent point exists** for `n ≥ 3`: `a_n f'(a_n) = n f(a_n)`, with `a_n > a₁`. -/
theorem exists_tangent {n : ℕ} (hn : 3 ≤ n) : ∃ a, a1 n < a ∧ a < 1 ∧ H n a = 0 := by
  have hn0 : 0 < n := by omega
  have hn' : (3 : ℝ) ≤ n := by exact_mod_cast hn
  -- `H(a₁) < 0`
  have ha1pos : 0 < a1 n := by
    unfold a1; apply Real.sqrt_pos.mpr; apply div_pos <;> linarith
  have hHa1 : H n (a1 n) < 0 := by
    have hs := santi_Icc (f := H n) (x := 0) (y := a1 n)
      ((continuousOn_H n).mono fun t ht => ⟨by linarith [ht.1], by linarith [ht.2, a1_lt_one hn0]⟩)
      (fun t ht => hasDerivAt_H n (by linarith [ht.1]) (by linarith [ht.2, a1_lt_one hn0]))
      (fun t ht => Q_neg hn0 ht.1 ht.2.le)
    have := hs ⟨le_rfl, ha1pos.le⟩ ⟨ha1pos.le, le_rfl⟩ ha1pos
    rwa [H_zero] at this
  -- `H(b) > 0` at `b = 1 − e^{−4n}`
  set b := 1 - Real.exp (-(4 * n)) with hbdef
  have he : Real.exp (-(4 * (n : ℝ))) ≤ 1 / 2 := by
    have : Real.exp (-(4 * (n : ℝ))) ≤ Real.exp (-1) := Real.exp_le_exp.mpr (by linarith)
    have h2 : Real.exp (-1) ≤ 1 / 2 := by
      rw [Real.exp_neg, inv_le_comm₀ (Real.exp_pos 1) (by norm_num)]
      linarith [Real.add_one_le_exp (1 : ℝ)]
    linarith
  have hb1 : b < 1 := by rw [hbdef]; linarith [Real.exp_pos (-(4 * (n : ℝ)))]
  have hbh : 1 / 2 ≤ b := by rw [hbdef]; linarith
  have hA : 2 * n ≤ A b := by
    unfold A
    have h1 : 0 ≤ Real.log (1 + b) := Real.log_nonneg (by linarith)
    have h2 : Real.log (1 - b) = -(4 * n) := by
      rw [hbdef, show 1 - (1 - Real.exp (-(4 * (n : ℝ)))) = Real.exp (-(4 * n)) by ring,
        Real.log_exp]
    rw [h2]; linarith
  have hf : fN b ≤ Real.log 2 := by
    have := fN_nonneg b
    unfold fN; rw [binEnt_eq]; linarith [Real.binEntropy_nonneg (p := (1 + b) / 2) (by linarith) (by linarith)]
  have hHb : 0 < H n b := by
    unfold H
    have hl2 : Real.log 2 < 1 := by
      have := Real.log_two_lt_d9; linarith
    have hn0' : (0 : ℝ) < n := by linarith
    nlinarith [mul_le_mul_of_nonneg_left hA (show (0 : ℝ) ≤ b by linarith)]
  have hab : a1 n ≤ b := (Q_nonneg_of_H hn0 (by linarith) hb1 hHb.le).2.le
  obtain ⟨a, ⟨h1, h2⟩, ha⟩ := intermediate_value_Icc hab
    ((continuousOn_H n).mono fun t ht => ⟨by linarith [ht.1, a1_nonneg n], by linarith [ht.2]⟩)
    ⟨hHa1.le, hHb.le⟩
  refine ⟨a, lt_of_le_of_ne h1 ?_, lt_of_le_of_lt h2 hb1, ha⟩
  rintro rfl; linarith

/-- `fN` rises on `[0, 1]`. -/
theorem fN_mono {x y : ℝ} (hx : 0 ≤ x) (hxy : x ≤ y) (hy : y ≤ 1) : fN x ≤ fN y := by
  have hc : Continuous fN := by unfold fN binEnt; fun_prop
  have hm := mono_Icc (f := fN) (x := x) (y := y) hc.continuousOn
    (fun t ht => hasDerivAt_fN (by linarith [ht.1]) (by linarith [ht.2]))
    (fun t ht => A_nonneg (by linarith [ht.1]) (by linarith [ht.2]))
  exact hm ⟨le_rfl, hxy⟩ ⟨hxy, le_rfl⟩ hxy

/-- At the tangent point the supporting line passes through the origin: `n f(a) = r(a) aⁿ`. -/
theorem tangent_touch {n : ℕ} (hn : 0 < n) {a : ℝ} (ha0 : 0 < a) (hH : H n a = 0) :
    n * fN a = r n a * a ^ n := by
  have := Dfun_self hn ha0
  rw [hH, neg_zero] at this
  unfold Dfun at this
  linarith

/-- `H ≥ 0` on `[a, 1)` once `H(a) ≥ 0`. -/
theorem H_nonneg_above {n : ℕ} (hn : 0 < n) {a b : ℝ} (ha0 : 0 < a) (hab : a ≤ b) (hb1 : b < 1)
    (hH : 0 ≤ H n a) : 0 ≤ H n b := by
  obtain ⟨hQa, ha1⟩ := Q_nonneg_of_H hn ha0 (lt_of_le_of_lt hab hb1) hH
  have hm := mono_Icc (f := H n) (x := a) (y := b)
    ((continuousOn_H n).mono fun t ht => ⟨by linarith [ht.1], by linarith [ht.2]⟩)
    (fun t ht => hasDerivAt_H n (by linarith [ht.1]) (by linarith [ht.2]))
    (fun t ht => hQa.trans (Q_mono ha1.le ht.1.le (by linarith [ht.2])))
  exact hH.trans (hm ⟨le_rfl, hab⟩ ⟨hab, le_rfl⟩ hab)

/-- **The explicit form, for every `n ≥ 3`.** With the tangent point `a_n` (`a_n f'(a_n) = n f(a_n)`),
`z_n = a_nⁿ` and `κ_n = r(a_n)`: `C_n(λ) = κ_n|λ| − f(λ)` for `|λ| ≤ z_n`, and
`C_n(λ) = g_n(λ) − f(λ)` for `z_n ≤ |λ| < 1` (and `C_n(1) = n − 1` bits, `wyner_one`). -/
theorem wyner_explicit {n : ℕ} (hn : 3 ≤ n) :
    ∃ a, a1 n < a ∧ a < 1 ∧ H n a = 0 ∧
      (∀ lam, |lam| ≤ a ^ n → wyner n lam = r n a * |lam| - fN lam) ∧
      (∀ lam, a ^ n ≤ |lam| → |lam| < 1 → wyner n lam = g n lam - fN lam) := by
  have hn0 : 0 < n := by omega
  obtain ⟨a, ha1, ha, hH⟩ := exists_tangent hn
  have ha0 : 0 < a := lt_of_le_of_lt (a1_nonneg n) ha1
  refine ⟨a, ha1, ha, hH, fun lam hl => ?_, fun lam hl hl1 => ?_⟩
  · have hmin : ∀ z, 0 ≤ z → z ≤ 1 → r n a * z ≤ g n z := by
      intro z h0 h1
      have := minorant hn0 ha0 ha hH.ge z h0 h1
      rw [Dfun_self hn0 ha0, hH, neg_zero, zero_add] at this
      exact this
    refine wyner_line hn0 (r_nonneg ha0 ha) hmin (pow_pos ha0 n) (pow_le_one₀ ha0.le ha.le) ?_ hl
    unfold g
    rw [abs_of_nonneg (pow_nonneg ha0.le _), pow_rpow_inv hn0 ha0.le]
    exact tangent_touch hn0 ha0 hH
  · set b := |lam| ^ ((1 : ℝ) / n) with hbdef
    have hbn : b ^ n = |lam| := rpow_inv_pow hn0 (abs_nonneg _)
    have hab : a ≤ b := by
      by_contra h
      push Not at h
      have := pow_lt_pow_left₀ h (Real.rpow_nonneg (abs_nonneg _) _) hn0.ne'
      rw [hbn] at this; linarith
    have hb1 : b < 1 := Real.rpow_lt_one (abs_nonneg _) hl1 (by positivity)
    exact wyner_curved hn0 (lt_of_lt_of_le ha0 hab) hb1 (H_nonneg_above hn0 ha0 hab hb1 hH.ge) hbn.symm

/-- **Two agents (and one)**: the curved form holds for every `0 < |λ| < 1`. -/
theorem wyner_two {n : ℕ} (hn0 : 0 < n) (hn : n ≤ 2) {lam : ℝ} (hl0 : 0 < |lam|) (hl1 : |lam| < 1) :
    wyner n lam = g n lam - fN lam := by
  have ha1 : a1 n = 0 := by
    unfold a1; apply Real.sqrt_eq_zero'.mpr
    have : (n : ℝ) ≤ 2 := by exact_mod_cast hn
    have : (0 : ℝ) < n := by exact_mod_cast hn0
    exact div_nonpos_of_nonpos_of_nonneg (by linarith) this.le
  set b := |lam| ^ ((1 : ℝ) / n) with hbdef
  have hbn : b ^ n = |lam| := rpow_inv_pow hn0 (abs_nonneg _)
  have hb0 : 0 < b := Real.rpow_pos_of_pos hl0 _
  have hb1 : b < 1 := Real.rpow_lt_one (abs_nonneg _) hl1 (by positivity)
  have hH : 0 ≤ H n b := by
    have hm := mono_Icc (f := H n) (x := 0) (y := b)
      ((continuousOn_H n).mono fun t ht => ⟨by linarith [ht.1], by linarith [ht.2]⟩)
      (fun t ht => hasDerivAt_H n (by linarith [ht.1]) (by linarith [ht.2]))
      (fun t ht => by
        have := Q_mono (n := n) (x := 0) (y := t) (by rw [ha1]) ht.1.le (by linarith [ht.2])
        rwa [Q_zero] at this)
    have := hm ⟨le_rfl, hb0.le⟩ ⟨hb0.le, le_rfl⟩ hb0.le
    rwa [H_zero] at this
  exact wyner_curved hn0 hb0 hb1 hH hbn.symm

/-- The tangent point (for `n ≥ 3`; `1/2` otherwise). -/
def tangentPt (n : ℕ) : ℝ := if h : 3 ≤ n then Classical.choose (exists_tangent h) else 1 / 2

/-- `κ_n = r(a_n) = n f(a_n)/a_nⁿ`, the slope of the linear regime. -/
def kappa (n : ℕ) : ℝ := r n (tangentPt n)

theorem tangentPt_spec {n : ℕ} (h : 3 ≤ n) :
    a1 n < tangentPt n ∧ tangentPt n < 1 ∧ H n (tangentPt n) = 0 := by
  unfold tangentPt; simp only [h, ↓reduceDIte]; exact Classical.choose_spec (exists_tangent h)

/-- `f(a₁) ≤ κ_n / n ≤ log 2` for `n ≥ 3`. -/
theorem kappa_bounds {n : ℕ} (h : 3 ≤ n) : fN (a1 n) ≤ kappa n / n ∧ kappa n / n ≤ Real.log 2 := by
  have hn0 : 0 < n := by omega
  have hn' : (0 : ℝ) < n := by exact_mod_cast hn0
  obtain ⟨ha1, ha, hH⟩ := tangentPt_spec h
  set a := tangentPt n
  have ha0 : 0 < a := lt_of_le_of_lt (a1_nonneg n) ha1
  have htouch := tangent_touch hn0 ha0 hH
  have hk : kappa n / n = fN a / a ^ n := by
    unfold kappa
    have : a ^ n ≠ 0 := pow_ne_zero _ ha0.ne'
    field_simp
    linarith
  constructor
  · rw [hk]
    have hpow : a ^ n ≤ 1 := pow_le_one₀ ha0.le ha.le
    have hpos : 0 < a ^ n := pow_pos ha0 n
    calc fN (a1 n) ≤ fN a := fN_mono (a1_nonneg n) ha1.le ha.le
      _ ≤ fN a / a ^ n := le_div_self (fN_nonneg a) hpos hpow
  · have := minorant hn0 ha0 ha hH.ge 1 zero_le_one le_rfl
    rw [Dfun_self hn0 ha0, hH, neg_zero, zero_add, mul_one, g_one] at this
    unfold kappa
    rw [div_le_iff₀ hn']
    linarith

/-- **`κ_n / n → log 2`**: the limiting slope in nats. -/
theorem kappa_div_tendsto :
    Tendsto (fun n : ℕ => kappa n / n) atTop (𝓝 (Real.log 2)) := by
  have hc : Continuous fN := by unfold fN binEnt; fun_prop
  have h1 : Tendsto (fun n : ℕ => ((n : ℝ) - 2) / n) atTop (𝓝 1) := by
    have : Tendsto (fun n : ℕ => (1 : ℝ) - 2 / n) atTop (𝓝 (1 - 0)) :=
      tendsto_const_nhds.sub (tendsto_const_div_atTop_nhds_zero_nat 2)
    rw [sub_zero] at this
    refine this.congr' ?_
    filter_upwards [eventually_ge_atTop 1] with n hn
    have : (n : ℝ) ≠ 0 := by exact_mod_cast (show n ≠ 0 by omega)
    field_simp
  have hlow : Tendsto (fun n : ℕ => fN (a1 n)) atTop (𝓝 (Real.log 2)) := by
    have hs : Tendsto (fun n : ℕ => Real.sqrt (((n : ℝ) - 2) / n)) atTop (𝓝 1) := by
      have := (Real.continuous_sqrt.tendsto 1).comp h1
      rw [Real.sqrt_one] at this
      exact this
    have := (hc.tendsto 1).comp hs
    rw [fN_one] at this
    exact this
  refine tendsto_of_tendsto_of_tendsto_of_le_of_le' hlow tendsto_const_nhds ?_ ?_
  · filter_upwards [eventually_ge_atTop 3] with n hn using (kappa_bounds hn).1
  · filter_upwards [eventually_ge_atTop 3] with n hn using (kappa_bounds hn).2
/-- At every fixed admissible correlation, including both endpoints,
the common information per terminal tends to |lam| bits in natural units. -/
theorem per_variable_limit (lam : ℝ) (hl : |lam| ≤ 1) :
    Tendsto (fun n : ℕ => wyner n lam / n) atTop (𝓝 (|lam| * Real.log 2)) := by
  have z := tendsto_const_div_atTop_nhds_zero_nat (fN lam)
  have low := (kappa_div_tendsto.const_mul |lam|).sub z
  have high := (tendsto_const_nhds (x := |lam| * Real.log 2)).sub z
  rw [sub_zero] at low high
  refine tendsto_of_tendsto_of_tendsto_of_le_of_le' low high ?_ ?_
  · filter_upwards [eventually_ge_atTop 3] with n hn
    have hn0 : 0 < n := by omega
    obtain ⟨ha,hb,he⟩ := tangentPt_spec hn
    have hp := lt_of_le_of_lt (a1_nonneg n) ha
    have bound : 0 + kappa n * |lam| ≤ env n lam := by
      apply env_ge_affine (r_nonneg hp hb) _ hl
      intro x hx hy
      have h := minorant hn0 hp hb he.ge x hx hy
      rw [Dfun_self hn0 hp,he,neg_zero] at h
      exact h
    simp only [wyner_eq hn0 hl,sub_div]
    rw [← mul_div_assoc,mul_comm |lam|]
    exact sub_le_sub (div_le_div_of_nonneg_right (by simpa using bound) (by positivity)) le_rfl
  · filter_upwards [eventually_ge_atTop 1] with n hn
    have hn0 : 0 < n := hn
    have hp : (0 : ℝ) < n := by exact_mod_cast hn0
    have h := env_le_chord (n := n) hn0 zero_lt_one le_rfl hl
    rw [div_one,g_one] at h
    simp only [wyner_eq hn0 hl,sub_div]
    refine sub_le_sub ?_ le_rfl
    rw [div_le_iff₀ hp]
    linarith

/-! ## Uniqueness and finite attainment including both endpoints -/

private theorem strict_Icc {f f' : ℝ → ℝ} {x y : ℝ} (hf : ContinuousOn f (Set.Icc x y))
    (hd : ∀ t ∈ Set.Ioo x y, HasDerivAt f (f' t) t) (hs : ∀ t ∈ Set.Ioo x y, 0 < f' t)
    (h : x < y) : f x < f y := by
  have m := strictMonoOn_of_hasDerivWithinAt_pos (convex_Icc x y) hf
    (fun t ht => by rw [interior_Icc] at ht ⊢; exact (hd t ht).hasDerivWithinAt)
    (fun t ht => by rw [interior_Icc] at ht; exact hs t ht)
  exact m ⟨le_rfl,h.le⟩ ⟨h.le,le_rfl⟩ h

theorem Q_strict {n : ℕ} (hn : 3 ≤ n) {a b : ℝ} (ha : a1 n ≤ a) (hab : a < b) (hb : b < 1) :
    Q n a < Q n b := by
  have h0 := a1_nonneg n
  refine strict_Icc (f := Q n)
    ((continuousOn_Q n).mono fun t ht => ⟨by linarith [ht.1], by linarith [ht.2]⟩)
    (fun t ht => hasDerivAt_Q n (by linarith [ht.1]) (by linarith [ht.2])) ?_ hab
  intro t ht
  have hp : (0 : ℝ) < n := by exact_mod_cast (show 0 < n by omega)
  have hsq := pow_lt_pow_left₀ (ha.trans_lt ht.1) h0 two_ne_zero
  rw [a1_sq (by omega : 2 ≤ n),div_lt_iff₀ hp] at hsq
  have ht0 := h0.trans_lt (ha.trans_lt ht.1)
  have ht1 := ht.2.trans hb
  exact div_pos (by nlinarith) (sq_pos_of_pos (by nlinarith))

theorem H_pos_above_root {n : ℕ} (hn : 3 ≤ n) {a b : ℝ}
    (ha : 0 < a) (hab : a < b) (hb : b < 1) (h : H n a = 0) : 0 < H n b := by
  obtain ⟨hq,ht⟩ := Q_nonneg_of_H (by omega : 0 < n) ha (hab.trans hb) h.ge
  rw [← h]
  exact strict_Icc (f := H n)
    ((continuousOn_H n).mono fun t e => ⟨by linarith [e.1],by linarith [e.2]⟩)
    (fun t e => hasDerivAt_H n (by linarith [e.1]) (by linarith [e.2]))
    (fun t e => hq.trans_lt (Q_strict hn ht.le e.1 (e.2.trans hb))) hab

theorem unique_tangent {n : ℕ} (hn : 3 ≤ n) :
    ∃! a ∈ Set.Ioo (0 : ℝ) 1, H n a = 0 := by
  obtain ⟨a,ha,hu,h⟩ := exists_tangent hn
  have hp := (a1_nonneg n).trans_lt ha
  refine ⟨a,⟨⟨hp,hu⟩,h⟩,?_⟩
  rintro b ⟨⟨hb,hb'⟩,e⟩
  exact le_antisymm (le_of_not_gt fun lt => e.not_gt (H_pos_above_root hn hp lt hb' h))
    (le_of_not_gt fun lt => h.not_gt (H_pos_above_root hn hb lt hu e))

theorem wyner_endpoint {n : ℕ} (hn : 0 < n) {lam : ℝ} (hl : |lam| = 1) :
    wyner n lam = g n lam - fN lam := by
  rw [wyner_eq hn hl.le]
  congr 1
  apply le_antisymm (env_le_g n hl.le)
  have : Nonempty (Cand lam) := ⟨point lam hl.le⟩
  refine le_ciInf fun k => ?_
  have hz : ∀ v, k.θ v * (1 - lam * k.z v) = 0 := by
    have hsum : ∑ v, k.θ v * (1 - lam * k.z v) = 0 := by
      simp only [mul_sub,mul_one,sum_sub_distrib,k.θ_sum,mul_left_comm (k.θ _) lam,
        ← mul_sum,k.mean]
      nlinarith [sq_abs lam]
    exact fun v => (sum_eq_zero_iff_of_nonneg fun v _ => mul_nonneg (k.θ_nonneg v)
      (sub_nonneg.mpr ((le_abs_self _).trans (by rw [abs_mul,hl,one_mul]; exact k.z_le v)))).1
        hsum v (mem_univ v)
  have h : ∀ v, k.θ v * g n (k.z v) = k.θ v * g n lam := by
    intro v
    rcases mul_eq_zero.mp (hz v) with e|e
    · rw [e]; ring
    · have he : |lam * k.z v| = 1 := by rw [show lam * k.z v = 1 by linarith,abs_one]
      rw [abs_mul,hl,one_mul] at he
      unfold g
      rw [he,hl]
  unfold value
  simp only [h,← Finset.sum_mul,k.θ_sum,one_mul,le_refl]

theorem wyner_explicit_unique {n : ℕ} (hn : 3 ≤ n) :
    ∃! a : ℝ, a ∈ Set.Ioo (0 : ℝ) 1 ∧ H n a = 0 ∧
      (∀ lam, |lam| ≤ a ^ n → wyner n lam = n * fN a / a ^ n * |lam| - fN lam) ∧
      (∀ lam, a ^ n ≤ |lam| → |lam| ≤ 1 → wyner n lam = g n lam - fN lam) := by
  obtain ⟨a,ha,hu,e,line,curve⟩ := wyner_explicit hn
  have hp := (a1_nonneg n).trans_lt ha
  have hn0 : 0 < n := by omega
  refine ⟨a,⟨⟨hp,hu⟩,e,?_,?_⟩,?_⟩
  · intro lam hl
    rw [line lam hl,tangent_touch hn0 hp e,mul_div_cancel_right₀ _ (pow_ne_zero _ hp.ne')]
  · intro lam hl h
    exact h.eq_or_lt.elim (wyner_endpoint hn0) (curve lam hl)
  · exact fun b hb => (unique_tangent hn).unique ⟨hb.1,hb.2.1⟩ ⟨⟨hp,hu⟩,e⟩

theorem wyner_pair {lam : ℝ} (hl : |lam| ≤ 1) : wyner 2 lam = g 2 lam - fN lam := by
  rcases hl.eq_or_lt with e|h
  · exact wyner_endpoint (by decide) e
  rcases (abs_nonneg lam).eq_or_lt with e|e
  · have z := abs_eq_zero.mp e.symm
    subst lam
    rw [wyner_eq (by decide) hl]
    congr 1
    apply le_antisymm (env_le_g 2 hl)
    rw [g_zero (by decide)]
    simpa using env_ge_affine (n := 2) (lam := 0) (c := 0) (s := 0)
      le_rfl (fun z _ _ => by simpa using g_nonneg 2 z) hl
  · exact wyner_two (by decide) le_rfl e h

theorem equal_magnitudes {n : ℕ} (hn : 0 < n) (a : Fin n → ℝ) {b : ℝ}
    (hb : 0 ≤ b) (he : ∀ i, |a i| = b) : g n (∏ i, a i) = ∑ i, fN (a i) := by
  have h (i) : fN (a i) = fN b := by rw [← fN_abs,he]
  unfold g
  rw [Finset.abs_prod]
  simp only [he,h,prod_const,sum_const,card_univ,Fintype.card_fin,pow_rpow_inv hn hb,nsmul_eq_mul]

theorem tangent_equality {n : ℕ} (hn : 0 < n) {b : ℝ} (hb : 0 < b) :
    g n (b^n) = r n b * b^n - H n b := by
  have h := Dfun_self hn hb
  unfold Dfun at h
  unfold g
  rw [abs_of_pos (pow_pos hb n),pow_rpow_inv hn hb.le]
  linarith

private theorem point_attains {n : ℕ} (hn : 0 < n) {lam : ℝ} (hl : |lam| ≤ 1)
    (eq : wyner n lam = g n lam - fN lam) : ∃ D : Decomp n lam, info D = wyner n lam := by
  refine ⟨realize hn (point lam hl),?_⟩
  rw [info_realize,eq]
  unfold value point
  rw [Fintype.sum_unique]
  simp

theorem finite_attainment {n : ℕ} (hn : 2 ≤ n) {lam : ℝ} (hl : |lam| ≤ 1) :
    ∃ D : Decomp n lam, info D = wyner n lam := by
  have hn0 : 0 < n := by omega
  rcases hn.eq_or_lt with e|h
  · subst n; exact point_attains hn0 hl (wyner_pair hl)
  obtain ⟨a,⟨ha,hH,line,curve⟩,_⟩ := wyner_explicit_unique h
  rcases le_total (a^n) |lam| with hcur|hlin
  · exact point_attains hn0 hl (curve lam hcur hl)
  let z₀ := a ^ n
  have hz0 : 0 < z₀ := pow_pos ha.1 _
  have hz1 : z₀ ≤ 1 := pow_le_one₀ ha.1.le ha.2.le
  let c : Cand lam :=
    { V := Bool
      θ := fun b => if b then |lam| / z₀ else 1 - |lam| / z₀
      z := fun b => if b then sgnR lam * z₀ else 0
      θ_nonneg := fun b => by
        have := div_le_one_of_le₀ (show |lam| ≤ z₀ from hlin) hz0.le
        cases b <;> simp <;> [linarith; positivity]
      θ_sum := by simp
      z_le := fun b => by
        cases b <;> simp
        rcases sgnR_sq lam with h | h <;> rw [h] <;> simp [abs_of_pos hz0, hz1]
      mean := by
        simp
        rw [mul_comm (sgnR lam) z₀, ← mul_assoc, div_mul_cancel₀ _ hz0.ne', mul_comm, sgnR_mul_abs] }
  refine ⟨realize hn0 c, ?_⟩
  rw [info_realize,line lam hlin]
  have e : g n (sgnR lam * z₀) = n * fN a := by
    unfold g
    rw [abs_mul]
    rcases sgnR_sq lam with hl'|hl' <;> rw [hl'] <;>
      simp only [abs_one,abs_neg,one_mul,show z₀ = a ^ n from rfl,
        abs_of_pos (pow_pos ha.1 n),pow_rpow_inv hn0 ha.1.le]
  simp [value,c,g_zero hn0,e]
  unfold z₀
  ring

end

end ParityWyner
