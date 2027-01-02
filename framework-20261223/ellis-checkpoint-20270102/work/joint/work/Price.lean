import Mathlib
/-! # What stays told? The price of shifting a told value. Lean 4.15.0, Mathlib v4.15.0. Agent-written, Jan 1, 2027. -/
open Finset
namespace Price
/-- **1. Yes-or-no readings.** A question f is forced by readings r (no unseen change shifts it) exactly when it is a sum of some of them. (F17 of the register.) -/
theorem forced_iff_sum {V ι : Type*} [AddCommGroup V] [Module (ZMod 2) V] [Finite ι] (r : ι → V →ₗ[ZMod 2] ZMod 2) (f : V →ₗ[ZMod 2] ZMod 2) :
    (∀ v, (∀ i, r i v = 0) → f v = 0) ↔ f ∈ Submodule.span (ZMod 2) (Set.range r) := by
  constructor
  · intro h
    refine mem_span_of_iInf_ker_le_ker (fun v hv => ?_)
    rw [Submodule.mem_iInf] at hv; exact h v (fun i => hv i)
  · intro h v hv
    have : ∀ g ∈ Submodule.span (ZMod 2) (Set.range r), g v = 0 := by
      intro g hg; induction hg using Submodule.span_induction with
      | mem x hx => obtain ⟨i, rfl⟩ := hx; exact hv i
      | zero => rfl
      | add x y _ _ hx hy => rw [LinearMap.add_apply, hx, hy, add_zero]
      | smul c x _ hx => rw [LinearMap.smul_apply, hx, smul_zero]
    exact this f h
/-- **2. Lengths.** h k is how strong wave k is, w k > 0 what it costs, a k how much it shifts the told value. No news shifts the told value by more than its cost times the sum of a²/w. -/
theorem shift_at_most {ι : Type*} (s : Finset ι) (a w h : ι → ℝ) (pos : ∀ k ∈ s, 0 < w k) :
    (∑ k ∈ s, a k * h k) ^ 2 ≤ (∑ k ∈ s, a k ^ 2 / w k) * ∑ k ∈ s, w k * h k ^ 2 := by
  refine Finset.sum_sq_le_sum_mul_sum_of_sq_eq_mul s (fun k hk => div_nonneg (sq_nonneg _) (pos k hk).le) (fun k hk => mul_nonneg (pos k hk).le (sq_nonneg _)) (fun k hk => ?_)
  have := (pos k hk).ne'; field_simp; ring
/-- And that much can be had: there is news that shifts the told value by 1 and costs 1 / sum. So 1 / sum is the price, exactly. -/
theorem price_met {ι : Type*} (s : Finset ι) (a w : ι → ℝ) (pos : ∀ k ∈ s, 0 < w k) (some_ : 0 < ∑ k ∈ s, a k ^ 2 / w k) :
    ∃ h : ι → ℝ, ∑ k ∈ s, a k * h k = 1 ∧ ∑ k ∈ s, w k * h k ^ 2 = 1 / ∑ k ∈ s, a k ^ 2 / w k := by
  set P := ∑ k ∈ s, a k ^ 2 / w k with hP
  refine ⟨fun k => a k / w k / P, ?_, ?_⟩
  · have : ∀ k ∈ s, a k * (a k / w k / P) = a k ^ 2 / w k / P := fun k _ => by ring
    rw [Finset.sum_congr rfl this, ← Finset.sum_div, ← hP, div_self some_.ne']
  · have : ∀ k ∈ s, w k * (a k / w k / P) ^ 2 = a k ^ 2 / w k / P ^ 2 := fun k hk => by have := (pos k hk).ne'; field_simp; ring
    rw [Finset.sum_congr rfl this, ← Finset.sum_div, ← hP]; field_simp; ring
/-- **3. Cuts without end.** Each cut lets in more waves. If the sum of a²/w over all of them is finite, a told value stays told: all news of cost c, at whatever cut, shifts it by c × sum at most (squared). -/
theorem stays_told {ι : Type*} (a w : ι → ℝ) (pos : ∀ k, 0 < w k) (fin : Summable fun k => a k ^ 2 / w k) (s : Finset ι) (h : ι → ℝ) :
    (∑ k ∈ s, a k * h k) ^ 2 ≤ (∑' k, a k ^ 2 / w k) * ∑ k ∈ s, w k * h k ^ 2 :=
  (shift_at_most s a w h fun k _ => pos k).trans (mul_le_mul_of_nonneg_right (sum_le_tsum s (fun k _ => div_nonneg (sq_nonneg _) (pos k).le) fin) (Finset.sum_nonneg fun k _ => mul_nonneg (pos k).le (sq_nonneg _)))
/-- **If it is not finite, a told value is lost:** for each cost ε, however small, some news of less cost shifts it by 1. -/
theorem lost {ι : Type*} (a w : ι → ℝ) (pos : ∀ k, 0 < w k) (inf : ¬ Summable fun k => a k ^ 2 / w k) (ε : ℝ) (hε : 0 < ε) :
    ∃ (s : Finset ι) (h : ι → ℝ), ∑ k ∈ s, a k * h k = 1 ∧ ∑ k ∈ s, w k * h k ^ 2 < ε := by
  have big : ∃ s : Finset ι, 1 / ε < ∑ k ∈ s, a k ^ 2 / w k := by
    by_contra no; push_neg at no
    exact inf (summable_of_sum_le (fun k => div_nonneg (sq_nonneg _) (pos k).le) no)
  obtain ⟨s, hs⟩ := big
  have p : 0 < ∑ k ∈ s, a k ^ 2 / w k := (one_div_pos.mpr hε).trans hs
  obtain ⟨h, h1, h2⟩ := price_met s a w (fun k _ => pos k) p
  exact ⟨s, h, h1, by rw [h2]; exact (one_div_lt hε p).mp hs⟩
/-! ## 4. A link has two directions across it. So the waves that shift a told length are a net in two directions, (i, j), with beat² = i² + j². -/
abbrev Wave := {p : ℤ × ℤ // p ≠ 0}
noncomputable def beat2 (p : Wave) : ℝ := (p.1.1 : ℝ) ^ 2 + (p.1.2 : ℝ) ^ 2
theorem beat2_ge (p : Wave) : 1 ≤ beat2 p := by
  obtain ⟨⟨i, j⟩, h⟩ := p
  have : 1 ≤ i ^ 2 + j ^ 2 := by
    by_contra c; push_neg at c
    have hi : i ^ 2 = 0 := by nlinarith [sq_nonneg i, sq_nonneg j]
    have hj : j ^ 2 = 0 := by nlinarith [sq_nonneg i, sq_nonneg j]
    exact h (Prod.ext (pow_eq_zero_iff two_ne_zero |>.mp hi) (pow_eq_zero_iff two_ne_zero |>.mp hj))
  unfold beat2; exact_mod_cast this
theorem beat2_pos (p : Wave) : 0 < beat2 p := lt_of_lt_of_le one_pos (beat2_ge p)
/-- The least energy (beat²): the sum has no end. -/
theorem energy_sum : ¬ Summable fun p : Wave => 1 / beat2 p := by
  intro h
  -- the wedge 1 ≤ j ≤ i: each row i gives at least 1 / (2 i)
  let e : (Σ n : ℕ, Fin (n+1)) → Wave := fun x => ⟨((x.1 : ℤ) + 1, (x.2 : ℤ) + 1), by intro c; have := congrArg Prod.fst c; simp at this; omega⟩
  have inj : Function.Injective e := by
    rintro ⟨n, a⟩ ⟨m, b⟩ h; simp only [e, Subtype.mk.injEq, Prod.mk.injEq] at h
    have : n = m := by omega
    subst this; have : a = b := by apply Fin.ext; omega
    rw [this]
  have h2 := (h.comp_injective inj).sigma
  have row : ∀ n : ℕ, (1:ℝ) / 2 * (1 / ((n:ℝ) + 1)) ≤ ∑' a : Fin (n+1), 1 / beat2 (e ⟨n, a⟩) := by
    intro n; rw [tsum_fintype]
    have np : (0:ℝ) < (n:ℝ) + 1 := by positivity
    have each : ∀ a : Fin (n+1), 1 / (2 * ((n:ℝ)+1)^2) ≤ 1 / beat2 (e ⟨n, a⟩) := by
      intro a; apply one_div_le_one_div_of_le (beat2_pos _)
      have hn : (a:ℕ) ≤ n := Nat.lt_succ_iff.mp a.2
      have hr : ((a:ℕ):ℝ) ≤ (n:ℝ) := by exact_mod_cast hn
      have ha : ((a:ℕ):ℝ) + 1 ≤ (n:ℝ) + 1 := by linarith
      have h0 : (0:ℝ) ≤ ((a:ℕ):ℝ) + 1 := by positivity
      simp only [beat2, e]; push_cast; nlinarith
    calc (1:ℝ) / 2 * (1 / ((n:ℝ) + 1)) = ∑ _a : Fin (n+1), 1 / (2 * ((n:ℝ)+1)^2) := by rw [Finset.sum_const, Finset.card_univ, Fintype.card_fin, nsmul_eq_mul]; push_cast; field_simp; ring
      _ ≤ _ := Finset.sum_le_sum fun a _ => each a
  have h3 : Summable fun n : ℕ => (1:ℝ) / 2 * (1 / ((n:ℝ) + 1)) := Summable.of_nonneg_of_le (fun n => by positivity) row h2
  have h4 : Summable fun n : ℕ => 1 / ((n:ℝ) + 1) := by simpa using h3.mul_left 2
  have h5 : Summable fun n : ℕ => 1 / (((n + 1 : ℕ) : ℝ)) := by simpa using h4
  exact Real.not_summable_one_div_natCast ((summable_nat_add_iff 1).mp h5)
/-- The greater of 1 and |i|. -/
noncomputable def m1 (i : ℤ) : ℝ := max 1 |(i:ℝ)|
theorem m1_one (i : ℤ) : 1 ≤ m1 i := le_max_left _ _
theorem m1_pos (i : ℤ) : 0 < m1 i := one_pos.trans_le (m1_one i)
theorem m1_sum (s : ℝ) (hs : 1 < s) : Summable fun i : ℤ => 1 / m1 i ^ s := by
  have h1 := (Real.summable_one_div_int_add_rpow 0 s).mpr hs
  refine Summable.of_norm_bounded_eventually _ h1 ?_
  have : ∀ᶠ i : ℤ in Filter.cofinite, i ≠ 0 := (Set.finite_singleton (0:ℤ)).subset (fun i hi => by simpa using hi)
  filter_upwards [this] with i hi
  have g : (1:ℝ) ≤ |(i:ℝ)| := by exact_mod_cast Int.one_le_abs hi
  have e : m1 i = |(i:ℝ)| := max_eq_right g
  rw [Real.norm_of_nonneg (one_div_pos.mpr (Real.rpow_pos_of_pos (m1_pos i) s)).le, e, add_zero]
theorem pairs (f : ℤ → ℝ) (h : Summable f) (h0 : ∀ i, 0 ≤ f i) : Summable fun p : ℤ × ℤ => f p.1 * f p.2 := h.mul_of_nonneg h h0 h0
theorem m1_le (p : Wave) : m1 p.1.1 * m1 p.1.2 ≤ beat2 p := by
  have b := beat2_ge p
  have key : ∀ x y : ℝ, 0 ≤ x → 0 ≤ y → 1 ≤ x^2 + y^2 → (x = 0 ∨ 1 ≤ x) → (y = 0 ∨ 1 ≤ y) → max 1 x * max 1 y ≤ x^2 + y^2 := by
    intro x y hx hy h1 cx cy
    rcases cx with rfl | cx <;> rcases cy with rfl | cy
    · norm_num at h1
    · rw [max_eq_left (by norm_num), max_eq_right cy]; nlinarith
    · rw [max_eq_right cx, max_eq_left (by norm_num)]; nlinarith
    · rw [max_eq_right cx, max_eq_right cy]; nlinarith [sq_nonneg (x - y)]
  have z : ∀ i : ℤ, |(i:ℝ)| = 0 ∨ 1 ≤ |(i:ℝ)| := by
    intro i; by_cases hi : i = 0
    · left; simp [hi]
    · right; exact_mod_cast Int.one_le_abs hi
  have := key |(p.1.1:ℝ)| |(p.1.2:ℝ)| (abs_nonneg _) (abs_nonneg _) (by simpa [beat2, sq_abs] using b) (z _) (z _)
  simpa [m1, beat2, sq_abs] using this
/-- The sum of beat to the power -2 s is finite exactly when s > 1. -/
theorem sum_iff (s : ℝ) : (Summable fun p : Wave => 1 / beat2 p ^ s) ↔ 1 < s := by
  constructor
  · intro h; by_contra c; push_neg at c
    refine energy_sum (Summable.of_nonneg_of_le (fun p => (one_div_pos.mpr (beat2_pos p)).le) (fun p => ?_) h)
    apply one_div_le_one_div_of_le (Real.rpow_pos_of_pos (beat2_pos p) s)
    calc beat2 p ^ s ≤ beat2 p ^ (1:ℝ) := Real.rpow_le_rpow_of_exponent_le (beat2_ge p) c
      _ = beat2 p := Real.rpow_one _
  · intro hs
    have gs : Summable fun p : Wave => (1 / m1 p.1.1 ^ s) * (1 / m1 p.1.2 ^ s) := (pairs (fun i => 1 / m1 i ^ s) (m1_sum s hs) fun i => (one_div_pos.mpr (Real.rpow_pos_of_pos (m1_pos i) s)).le).comp_injective (i := fun p : Wave => p.1) Subtype.val_injective
    refine Summable.of_nonneg_of_le (fun p => (one_div_pos.mpr (Real.rpow_pos_of_pos (beat2_pos p) s)).le) (fun p => ?_) gs
    rw [one_div_mul_one_div, ← Real.mul_rpow (m1_pos _).le (m1_pos _).le]
    exact one_div_le_one_div_of_le (Real.rpow_pos_of_pos (mul_pos (m1_pos _) (m1_pos _)) s) (Real.rpow_le_rpow (mul_pos (m1_pos _) (m1_pos _)).le (m1_le p) (by linarith))
/-- **5. Which rule keeps told lengths?** The rule "least sum of acts × beat^n" gives a wave the cost beat^(n+1) for its strength squared. Each wave shifts the told length by its strength (a = 1). Then told lengths stay told exactly when n > 1. -/
theorem told_lengths (n : ℝ) : (Summable fun p : Wave => (1:ℝ) ^ 2 / beat2 p ^ ((n + 1) / 2)) ↔ 1 < n := by
  have : (fun p : Wave => (1:ℝ) ^ 2 / beat2 p ^ ((n + 1) / 2)) = fun p : Wave => 1 / beat2 p ^ ((n + 1) / 2) := by funext p; rw [one_pow]
  rw [this, sum_iff]; constructor <;> intro h <;> linarith
/-- So with the least energy (n = 1) each told length is lost, and with the least gap (n = 3) it stays. -/
theorem energy_loses (ε : ℝ) (hε : 0 < ε) : ∃ (s : Finset Wave) (h : Wave → ℝ), ∑ k ∈ s, 1 * h k = 1 ∧ ∑ k ∈ s, beat2 k ^ (((1:ℝ) + 1) / 2) * h k ^ 2 < ε :=
  lost (fun _ => 1) _ (fun p => Real.rpow_pos_of_pos (beat2_pos p) _) (fun h => absurd ((told_lengths 1).mp h) (lt_irrefl _)) ε hε
theorem gap_keeps (s : Finset Wave) (h : Wave → ℝ) : (∑ k ∈ s, 1 * h k) ^ 2 ≤ (∑' k : Wave, (1:ℝ) ^ 2 / beat2 k ^ (((3:ℝ) + 1) / 2)) * ∑ k ∈ s, beat2 k ^ (((3:ℝ) + 1) / 2) * h k ^ 2 :=
  stays_told (fun _ => 1) _ (fun p => Real.rpow_pos_of_pos (beat2_pos p) _) ((told_lengths 3).mpr (by norm_num)) s h
/-- **6. The first odd one.** A rule that reads place by place has an even power of the beat in its cost, so n is odd. The least odd n that keeps told lengths is 3: the least gap. -/
theorem first_odd (n : ℕ) (odd : n % 2 = 1) (keeps : Summable fun p : Wave => (1:ℝ) ^ 2 / beat2 p ^ (((n:ℝ) + 1) / 2)) : 3 ≤ n := by
  have := (told_lengths n).mp keeps; have : 1 < n := by exact_mod_cast this
  omega
end Price
#print axioms Price.forced_iff_sum
#print axioms Price.shift_at_most
#print axioms Price.price_met
#print axioms Price.stays_told
#print axioms Price.lost
#print axioms Price.energy_sum
#print axioms Price.sum_iff
#print axioms Price.told_lengths
#print axioms Price.energy_loses
#print axioms Price.gap_keeps
#print axioms Price.first_odd
