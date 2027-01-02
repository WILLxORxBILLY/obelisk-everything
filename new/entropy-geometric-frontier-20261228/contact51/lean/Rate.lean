import Mathlib.Tactic

/- Conditional accounting in log base sqrt(2).
   The uniform displacement hypothesis concerns the seven-leaf renewal trees.
   No disturbance model or receipt channel is obtained from arithmetic. -/
namespace Rate51

/-- Difference between two coupled histories. Each generation uses
    seven inherited leaves with the same incoming displacement and
    six internal nodes with opposite extremal errors. -/
theorem prefixGap (N : ℕ) (e : ℝ) (g : ℕ → ℝ)
    (step : ∀ n < N, g (n+1) = 7 * g n + 12 * e) :
    g N = 7^N * g 0 + 2 * e * (7^N - 1) := by
  induction N with
  | zero => ring
  | succ n ih =>
    have h := ih (fun j hj => step j (by omega))
    rw [step n (by omega), h, pow_succ]
    ring

theorem forcedGap (e : ℝ) (g : ℕ → ℝ)
    (start : g 0 = 0) (step : ∀ n, g (n+1) = 7 * g n + 12 * e) (n : ℕ) :
    g n = 2 * e * (7^n - 1) := by
  simpa [start] using prefixGap n e g (fun i _ => step i)

theorem threshold (g : ℕ → ℝ) (start : g 0 = 0)
    (step : ∀ n, g (n+1) = 7 * g n + 12 * (1/10000000)) :
    g 8 = 115296/100000 ∧ g 8 < 207/100 ∧
    g 9 = 80707212/10000000 ∧ 207/100 < g 9 ∧ 6 < g 9 := by
  rw [forcedGap _ _ start step 8, forcedGap _ _ start step 9]
  norm_num

theorem noBlindNine (u v : ℕ → ℝ)
    (start : u 0 = v 0)
    (step : ∀ n < 9, u (n+1) - v (n+1) = 7 * (u n - v n) + 12 * (1/10000000))
    (hu : u 9 ≤ 3) (hv : -3 ≤ v 9) : False := by
  have h := prefixGap 9 (1/10000000) (fun n => u n - v n) step
  rw [start] at h
  norm_num at h
  linarith

/-- If two offsets see the same branch and contact disturbances, the
    initial shift expands once per leaf. -/
theorem commonShift (N : ℕ) (u v : ℕ → ℝ)
    (step : ∀ n < N, u (n+1) - v (n+1) = 7 * (u n - v n)) :
    u N - v N = 7^N * (u 0 - v 0) := by
  have h := prefixGap N 0 (fun n => u n - v n) (by
    intro n hn
    simpa using step n hn)
  simpa using h

theorem cellWidth (N : ℕ) (x y s t a w : ℝ)
    (hx : x ∈ Set.Icc a (a+w)) (hy : y ∈ Set.Icc a (a+w))
    (shift : x-y = 7^N*(s-t)) :
    |s-t| ≤ w / 7^N := by
  have h : 0 < (7 : ℝ)^N := by positivity
  apply (le_div_iff₀ h).mpr
  rw [mul_comm, ← abs_of_pos h, ← abs_mul, ← shift, abs_le]
  exact ⟨by linarith [hx.1,hy.2], by linarith [hx.2,hy.1]⟩

variable {I T : Type*}

/-- Public transcripts separate sufficiently spaced offsets under the
    same-branch amplification law. -/
theorem packing (N : ℕ) (a w δ : ℝ) (positive : 0 < δ)
    (init last : I → ℝ) (record : I → T)
    (bound : ∀ i, last i ∈ Set.Icc a (a+w))
    (couple : ∀ i j, record i = record j → last i-last j = 7^N*(init i-init j))
    (apart : ∀ i j, i ≠ j → (w+δ)/7^N ≤ |init i-init j|) :
    Function.Injective record := by
  intro i j h
  by_contra ne
  have gap := cellWidth N _ _ _ _ _ _ (bound i) (bound j) (couple i j h)
  have too : w / (7 : ℝ)^N < (w+δ)/7^N :=
    (div_lt_div_iff_of_pos_right (by positivity)).mpr (by linarith)
  exact (not_le_of_gt too) ((apart i j ne).trans gap)

theorem recordCount [Fintype I] [Fintype T] (N : ℕ) (δ : ℝ) (positive : 0 < δ)
    (init last : I → ℝ) (record : I → T)
    (bound : ∀ i, last i ∈ Set.Icc (-1/10 : ℝ) (197/100))
    (couple : ∀ i j, record i = record j → last i-last j = 7^N*(init i-init j))
    (apart : ∀ i j, i ≠ j → (207/100+δ)/7^N ≤ |init i-init j|) :
    Fintype.card I ≤ Fintype.card T := by
  apply Fintype.card_le_of_injective record
  apply packing N (-1/10) (207/100) δ positive init last record _ couple apart
  intro i
  convert bound i using 2
  norm_num

end Rate51
#print axioms Rate51.prefixGap
#print axioms Rate51.forcedGap
#print axioms Rate51.threshold
#print axioms Rate51.noBlindNine
#print axioms Rate51.commonShift
#print axioms Rate51.cellWidth
#print axioms Rate51.packing
#print axioms Rate51.recordCount
