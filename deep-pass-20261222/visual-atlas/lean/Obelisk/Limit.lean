/-
  Theorem 5 of RESULTS.md, second part: the limit. Agent-written. Lean 4.15.0 with Mathlib v4.15.0.
-/
import Obelisk.Rounds

set_option linter.unusedSectionVars false
open Finset Filter Topology

namespace Obelisk

variable {V : Type*} [AddCommGroup V] [DecidableEq V] {C : Comparison V} {M : Finset V} {hne : (pairs C M).Nonempty}

/-- complete rounds: after each round the things are the start b and one thing for each pair that was there before the round -/
def IsRounds (C : Comparison V) (M : Finset V) (b : V → ℝ) (x : ℕ → V → ℝ) : Prop := ∀ t, ∀ w ∈ M, x (t + 1) w = b w + Q C M (x t) w

variable {b : V → ℝ} {x : ℕ → V → ℝ}

theorem growth (hM : Closed C M) (ht : Touched C M) (hb : ∀ w ∈ M, 0 ≤ b w) (hr : IsRounds C M b x) (h1 : ∀ w ∈ M, 1 ≤ x 0 w) :
    ∀ t, ∀ w ∈ M, (2 : ℝ) ^ t ≤ x t w := by
  intro t
  induction t with
  | zero => intro w hw; simpa using h1 w hw
  | succ t ih =>
    intro w hw
    have h2 := Q_lower hM ht (by positivity) ih hw
    have h3 : (1 : ℝ) ≤ 2 ^ t := one_le_pow₀ (by norm_num)
    rw [hr t w hw, pow_succ]
    nlinarith [hb w hw]

/-- the part of the start, against what a round makes, is at most B / 2^t -/
theorem small (hM : Closed C M) (ht : Touched C M) (hb : ∀ w ∈ M, 0 ≤ b w) (hr : IsRounds C M b x) (h1 : ∀ w ∈ M, 1 ≤ x 0 w) (t : ℕ) {w : V} (hw : w ∈ M) :
    b w ≤ (∑ v ∈ M, b v) / 2 ^ t * Q C M (x t) w := by
  have h2 := Q_lower hM ht (by positivity) (growth hM ht hb hr h1 t) hw
  have h3 : (1 : ℝ) ≤ 2 ^ t := one_le_pow₀ (by norm_num)
  have h4 : b w ≤ ∑ v ∈ M, b v := Finset.single_le_sum hb hw
  have h5 : (2 : ℝ) ^ t ≤ Q C M (x t) w := by nlinarith
  have h6 : 0 ≤ ∑ v ∈ M, b v := Finset.sum_nonneg hb
  calc b w ≤ ∑ v ∈ M, b v := h4
    _ = (∑ v ∈ M, b v) / 2 ^ t * 2 ^ t := by field_simp
    _ ≤ _ := mul_le_mul_of_nonneg_left h5 (by positivity)

/-- inequality (1) of the proof -/
theorem K_step (hM : Closed C M) (ht : Touched C M) (hb : ∀ w ∈ M, 0 ≤ b w) (hr : IsRounds C M b x) (h1 : ∀ w ∈ M, 1 ≤ x 0 w) (t : ℕ) :
    K hne (x (t + 1)) ≤ (1 + (∑ v ∈ M, b v) / 2 ^ t) * K hne (x t) := by
  have pos : ∀ t, ∀ w ∈ M, 0 < x t w := fun t w hw => lt_of_lt_of_le (by positivity) (growth hM ht hb hr h1 t w hw)
  have hB : 0 ≤ (∑ v ∈ M, b v) / 2 ^ t := div_nonneg (Finset.sum_nonneg hb) (by positivity)
  apply K_le (pos (t + 1))
  intro a ha c hc h
  rw [hr t a ha, hr t c hc]
  have h2 := lemma_one hM (fun a ha => (pos t a ha).le) (within_K (hne := hne) (pos t)) a ha c hc h
  have h3 := small hM ht hb hr h1 t ha
  have h4 := Q_pos hM ht (pos t) hc
  have h5 := one_le_K (hne := hne) (pos t)
  have h6 := hb c hc
  have h7 : 0 ≤ (1 + (∑ v ∈ M, b v) / 2 ^ t) * K hne (x t) := by positivity
  calc b a + Q C M (x t) a ≤ (1 + (∑ v ∈ M, b v) / 2 ^ t) * Q C M (x t) a := by linarith
    _ ≤ (1 + (∑ v ∈ M, b v) / 2 ^ t) * (K hne (x t) * Q C M (x t) c) := mul_le_mul_of_nonneg_left h2 (by linarith)
    _ = (1 + (∑ v ∈ M, b v) / 2 ^ t) * K hne (x t) * Q C M (x t) c := by ring
    _ ≤ (1 + (∑ v ∈ M, b v) / 2 ^ t) * K hne (x t) * (b c + Q C M (x t) c) := mul_le_mul_of_nonneg_left (by linarith) h7

theorem half_pow_tendsto (B : ℝ) : Tendsto (fun t : ℕ => B / 2 ^ t) atTop (𝓝 0) := by
  have := (tendsto_pow_atTop_nhds_zero_of_lt_one (by norm_num : (0 : ℝ) ≤ 1 / 2) (by norm_num)).const_mul B
  simpa [div_eq_mul_inv, inv_pow] using this

/-- the largest ratio has a limit, and it is bounded -/
theorem K_limit (hM : Closed C M) (ht : Touched C M) (hb : ∀ w ∈ M, 0 ≤ b w) (hr : IsRounds C M b x) (h1 : ∀ w ∈ M, 1 ≤ x 0 w) :
    ∃ L c : ℝ, 1 ≤ L ∧ Tendsto (fun t => K hne (x t)) atTop (𝓝 L) ∧ ∀ t, K hne (x t) ≤ c := by
  set B := ∑ v ∈ M, b v with hBdef
  have hB : 0 ≤ B := Finset.sum_nonneg hb
  have pos : ∀ t, ∀ w ∈ M, 0 < x t w := fun t w hw => lt_of_lt_of_le (by positivity) (growth hM ht hb hr h1 t w hw)
  have one : ∀ t, 1 ≤ K hne (x t) := fun t => one_le_K (pos t)
  let g : ℕ → ℝ := fun t => K hne (x t) * Real.exp (2 * (B / 2 ^ t))
  have hg : Antitone g := by
    apply antitone_nat_of_succ_le
    intro t
    have h2 := K_step (hne := hne) hM ht hb hr h1 t
    have h3 := Real.add_one_le_exp (B / 2 ^ t)
    have e : 2 * (B / 2 ^ (t + 1)) = B / 2 ^ t := by rw [pow_succ]; field_simp; ring
    have e2 : Real.exp (2 * (B / 2 ^ t)) = Real.exp (B / 2 ^ t) * Real.exp (B / 2 ^ t) := by rw [← Real.exp_add]; ring_nf
    show K hne (x (t + 1)) * Real.exp (2 * (B / 2 ^ (t + 1))) ≤ K hne (x t) * Real.exp (2 * (B / 2 ^ t))
    rw [e, e2]
    have p := Real.exp_pos (B / 2 ^ t)
    have k := one t
    calc K hne (x (t + 1)) * Real.exp (B / 2 ^ t) ≤ ((1 + B / 2 ^ t) * K hne (x t)) * Real.exp (B / 2 ^ t) := mul_le_mul_of_nonneg_right h2 p.le
      _ ≤ (Real.exp (B / 2 ^ t) * K hne (x t)) * Real.exp (B / 2 ^ t) := by
          apply mul_le_mul_of_nonneg_right _ p.le
          exact mul_le_mul_of_nonneg_right (by linarith) (by linarith)
      _ = _ := by ring
  have low : ∀ t, 1 ≤ g t := by
    intro t
    have h3 : 1 ≤ Real.exp (2 * (B / 2 ^ t)) := Real.one_le_exp (by positivity)
    have := one t
    show 1 ≤ K hne (x t) * Real.exp (2 * (B / 2 ^ t))
    nlinarith
  have bdd : BddBelow (Set.range g) := ⟨1, by rintro _ ⟨t, rfl⟩; exact low t⟩
  have lim := tendsto_atTop_ciInf hg bdd
  have e0 : Tendsto (fun t : ℕ => Real.exp (-(2 * (B / 2 ^ t)))) atTop (𝓝 1) := by
    have := ((half_pow_tendsto B).const_mul 2).neg
    have h := (Real.continuous_exp.tendsto _).comp this
    simpa using h
  refine ⟨⨅ i, g i, g 0, le_ciInf low, ?_, ?_⟩
  · have := lim.mul e0
    rw [mul_one] at this
    refine this.congr (fun t => ?_)
    show K hne (x t) * Real.exp (2 * (B / 2 ^ t)) * Real.exp (-(2 * (B / 2 ^ t))) = K hne (x t)
    rw [mul_assoc, ← Real.exp_add]; simp
  · intro t
    have h2 : g t ≤ g 0 := hg (Nat.zero_le t)
    have h3 : 1 ≤ Real.exp (2 * (B / 2 ^ t)) := Real.one_le_exp (by positivity)
    have h4 : K hne (x t) ≤ g t := by
      show K hne (x t) ≤ K hne (x t) * Real.exp (2 * (B / 2 ^ t))
      nlinarith [one t]
    exact h4.trans h2

theorem K_congr {y z : V → ℝ} (h : ∀ a ∈ M, y a = z a) : K hne y = K hne z := by
  unfold K
  apply Finset.sup'_congr hne rfl
  intro p hp
  obtain ⟨h1, h2, _⟩ := mem_pairs.1 hp
  rw [h _ h1, h _ h2]

theorem Q_congr (hM : Closed C M) {y z : V → ℝ} (h : ∀ a ∈ M, y a = z a) {w : V} (hw : w ∈ M) : Q C M y w = Q C M z w := by
  apply Finset.sum_congr rfl
  intro u hu
  obtain ⟨h1, h2⟩ := mem_filter.1 hu
  rw [h _ h1, h _ (hM u h1 w hw h2)]

/-- two rounds against two rounds without the start -/
theorem K_two (hM : Closed C M) (ht : Touched C M) (hb : ∀ w ∈ M, 0 ≤ b w) (hr : IsRounds C M b x) (h1 : ∀ w ∈ M, 1 ≤ x 0 w) (t : ℕ) :
    K hne (x (t + 2)) ≤ (1 + (∑ v ∈ M, b v) / 2 ^ (t + 1)) * (1 + (∑ v ∈ M, b v) / 2 ^ t) ^ 2 * K hne (Q C M (Q C M (x t))) := by
  have pos : ∀ t, ∀ w ∈ M, 0 < x t w := fun t w hw => lt_of_lt_of_le (by positivity) (growth hM ht hb hr h1 t w hw)
  set d := (∑ v ∈ M, b v) / 2 ^ t
  set d' := (∑ v ∈ M, b v) / 2 ^ (t + 1)
  have hd : 0 ≤ d := div_nonneg (Finset.sum_nonneg hb) (by positivity)
  have hd' : 0 ≤ d' := div_nonneg (Finset.sum_nonneg hb) (by positivity)
  have q1 : ∀ a ∈ M, 0 < Q C M (x t) a := fun a ha => Q_pos hM ht (pos t) ha
  have q2 : ∀ a ∈ M, 0 < Q C M (Q C M (x t)) a := fun a ha => Q_pos hM ht q1 ha
  have up : ∀ a ∈ M, x (t + 2) a ≤ (1 + d') * (1 + d) ^ 2 * Q C M (Q C M (x t)) a := by
    intro a ha
    have s1 := small hM ht hb hr h1 (t + 1) ha
    have s2 : Q C M (x (t + 1)) a ≤ (1 + d) ^ 2 * Q C M (Q C M (x t)) a := by
      rw [← Q_smul]
      apply Q_mono hM (fun a ha => (pos (t + 1) a ha).le) _ ha
      intro c hc
      have := small hM ht hb hr h1 t hc
      rw [hr t c hc]; linarith
    rw [show t + 2 = (t + 1) + 1 from rfl, hr (t + 1) a ha]
    calc b a + Q C M (x (t + 1)) a ≤ (1 + d') * Q C M (x (t + 1)) a := by linarith
      _ ≤ (1 + d') * ((1 + d) ^ 2 * Q C M (Q C M (x t)) a) := mul_le_mul_of_nonneg_left s2 (by linarith)
      _ = _ := by ring
  have down : ∀ a ∈ M, Q C M (Q C M (x t)) a ≤ x (t + 2) a := by
    intro a ha
    rw [show t + 2 = (t + 1) + 1 from rfl, hr (t + 1) a ha]
    have : Q C M (Q C M (x t)) a ≤ Q C M (x (t + 1)) a := by
      apply Q_mono hM (fun a ha => (q1 a ha).le) _ ha
      intro c hc
      rw [hr t c hc]; linarith [hb c hc]
    linarith [hb a ha]
  apply K_le (pos (t + 2))
  intro a ha c hc h
  have w := within_K (hne := hne) q2 a ha c hc h
  have k := one_le_K (hne := hne) q2
  have e : 0 ≤ (1 + d') * (1 + d) ^ 2 := by positivity
  calc x (t + 2) a ≤ (1 + d') * (1 + d) ^ 2 * Q C M (Q C M (x t)) a := up a ha
    _ ≤ (1 + d') * (1 + d) ^ 2 * (K hne (Q C M (Q C M (x t))) * Q C M (Q C M (x t)) c) := mul_le_mul_of_nonneg_left w e
    _ = (1 + d') * (1 + d) ^ 2 * K hne (Q C M (Q C M (x t))) * Q C M (Q C M (x t)) c := by ring
    _ ≤ _ := mul_le_mul_of_nonneg_left (down c hc) (by positivity)

end Obelisk
