import Sharp

/-! Finite rows with arbitrary nonnegative weights, including unattained labels.
All conclusions on row entropy are in bits. -/
set_option autoImplicit false
noncomputable section
namespace Modal
open Real Finset

variable {ι : Type*} [Fintype ι]

def bits (v : ι → ℝ) : ℝ := (∑ i, negMulLog (v i)) / log 2

def excess (m : ℝ) : ℝ := max 0 (2*m-1)

structure Row (v : ι → ℝ) (j : ι) : Prop where
  nn : ∀ i, 0 ≤ v i
  mass : ∑ i, v i = 1
  peak : ∀ i, v i ≤ v j

variable {v : ι → ℝ} {j : ι}

theorem cap {x c : ℝ} (hx : 0 ≤ x) (h : x ≤ c) :
    -x * log c ≤ negMulLog x ∧
    (-x * log c = negMulLog x ↔ x = 0 ∨ x = c) := by
  by_cases h₀ : x = 0
  · simp [h₀]
  by_cases h₁ : x = c
  · simp [h₁, negMulLog]
  have hs : -x * log c < negMulLog x :=
    mul_lt_mul_of_neg_left (log_lt_log (hx.lt_of_ne (Ne.symm h₀)) (h.lt_of_ne h₁))
      (neg_neg_of_pos (hx.lt_of_ne (Ne.symm h₀)))
  exact ⟨hs.le,iff_of_false hs.ne (not_or.mpr ⟨h₀,h₁⟩)⟩

theorem minEntropy (r : Row v j) :
    -log (v j) ≤ ∑ i, negMulLog (v i) ∧
    (-log (v j) = ∑ i, negMulLog (v i) ↔ ∀ i, v i = 0 ∨ v i = v j) := by
  have h : ∀ i ∈ univ, -v i * log (v j) ≤ negMulLog (v i) :=
    fun i _ => (cap (r.nn i) (r.peak i)).1
  have q : ∑ i, -v i * log (v j) = -log (v j) := by
    rw [← sum_mul, sum_neg_distrib, r.mass, neg_one_mul]
  rw [← q,sum_eq_sum_iff_of_le h]
  exact ⟨sum_le_sum h,by simp only [mem_univ, forall_true_left]
                         exact forall_congr' fun i => (cap (r.nn i) (r.peak i)).2⟩

theorem binary (r : Row v j) : binEntropy (v j) ≤ ∑ i, negMulLog (v i) := by
  classical
  have s : ∑ i ∈ univ.erase j, v i = 1 - v j := by
    rw [sum_erase_eq_sub (mem_univ j),r.mass]
  have h : negMulLog (1-v j) ≤ ∑ i ∈ univ.erase j, negMulLog (v i) := by
    calc
      _ = ∑ i ∈ univ.erase j, -v i * log (1-v j) := by
        rw [← sum_mul, sum_neg_distrib, s, negMulLog]
      _ ≤ _ := by
        apply sum_le_sum
        intro i hi
        exact (cap (r.nn i) (s ▸ single_le_sum (f := v) (fun k _ => r.nn k) hi)).1
  rw [binEntropy_eq_negMulLog_add_negMulLog_one_sub,← add_sum_erase _ _ (mem_univ j)]
  exact add_le_add le_rfl h

theorem peak_range (r : Row v j) : 0 < v j ∧ v j ≤ 1 := by
  have hi : v j ≤ ∑ i, v i := single_le_sum (f := v) (fun k _ => r.nn k) (mem_univ j)
  rw [r.mass] at hi
  refine ⟨?_,hi⟩
  by_contra! h
  have z : ∑ i, v i ≤ 0 := sum_nonpos (fun i _ => (r.peak i).trans h)
  rw [r.mass] at z
  norm_num at z

theorem small_peak (r : Row v j) (h : v j < 1/2) : 2*(1-v j) < bits v := by
  have h₂ := log_lt_sub_one_of_pos (show (0:ℝ) < 2 by norm_num) (by norm_num)
  have h₃ := log_lt_sub_one_of_pos (show 0 < 2*v j by linarith [(peak_range r).1])
    (by linarith)
  rw [log_mul (by norm_num) (peak_range r).1.ne'] at h₃
  rw [bits, lt_div_iff₀ (log_pos (by norm_num))]
  nlinarith only [h₃,(minEntropy r).1, mul_lt_mul_of_pos_left h₂ (show 0 < 1 - 2*v j by linarith)]

theorem large_peak (r : Row v j) (h : 1/2 ≤ v j) :
    1-(2*v j-1)^2 ≤ bits v ∧
    (1-(2*v j-1)^2 = bits v → v j = 1/2 ∨ v j = 1) := by
  have h₁ := (peak_range r).2
  have b := EntropyFrontier.baseline (2*v j-1) ⟨by linarith,by linarith⟩
  rw [EntropyFrontier.G, show (1+(2*v j-1))/2 = v j by ring] at b
  have p := log_pos (show (1:ℝ) < 2 by norm_num)
  rw [bits,le_div_iff₀ p,eq_div_iff p.ne']
  refine ⟨b.1.trans (binary r),fun e => ?_⟩
  have eq := b.2.mp (b.1.antisymm (e.symm ▸ binary r))
  rcases eq with w|w|w
  · linarith
  · left; linarith
  · right; linarith

theorem square (r : Row v j) :
    1-(excess (v j))^2 ≤ bits v ∧
    (1-(excess (v j))^2 = bits v → v j = 1/2 ∨ v j = 1) := by
  rcases lt_or_ge (v j) (1/2) with h|h
  · rw [excess,max_eq_left (by linarith)]
    have t := small_peak r h
    constructor
    · linarith
    · intro e; linarith
  · rw [excess,max_eq_right (by linarith)]
    exact large_peak r h

theorem linear (r : Row v j) :
    2*(1-v j) ≤ bits v ∧
    (2*(1-v j) = bits v → v j = 1/2 ∨ v j = 1) := by
  rcases lt_or_ge (v j) (1/2) with h|h
  · exact ⟨(small_peak r h).le,fun e => ((small_peak r h).ne e).elim⟩
  have w : 2*(1-v j) ≤ 1-(2*v j-1)^2 := by nlinarith [(peak_range r).2]
  have t := large_peak r h
  exact ⟨w.trans t.1,fun e => t.2 (t.1.antisymm (e.symm ▸ w))⟩

theorem equality_shape (r : Row v j) (h : 2*(1-v j) = bits v) :
    (v j = 1/2 ∨ v j = 1) ∧ ∀ i, v i = 0 ∨ v i = v j := by
  have a := (linear r).2 h
  refine ⟨a,(minEntropy r).2.mp ?_⟩
  rw [bits, eq_div_iff (log_pos (by norm_num)).ne'] at h
  rw [← h]
  rcases a with e|e
  · simp [e,one_div]; ring
  · simp [e]

/-- Relative to the quadratic bound, each residual label of mass at
most c ≤ 1/2 contributes at least c's surplus per unit of mass. -/
def unitGap (x : ℝ) : ℝ := -log x - 2*(1-x)*log 2

def gap (x : ℝ) : ℝ := negMulLog x - 2*(x-x^2)*log 2

theorem gap_eq (x : ℝ) : gap x = x * unitGap x := by
  unfold gap negMulLog unitGap
  ring

theorem compare_gap {x c : ℝ} (hx : 0 ≤ x) (h : x ≤ c) (hc : c ≤ 1/2) :
    x * unitGap c ≤ gap x := by
  rw [gap_eq]
  rcases hx.eq_or_lt with hz|hp
  · simp [←hz]
  refine mul_le_mul_of_nonneg_left ?_ hx
  have cp := hp.trans_le h
  have w := log_le_sub_one_of_pos (div_pos hp cp)
  rw [log_div hp.ne' cp.ne'] at w
  have k : x/c - 1 ≤ 2*(x-c) := by
    rw [sub_le_iff_le_add,div_le_iff₀ cp]
    nlinarith [mul_nonneg (sub_nonneg.mpr h) (sub_nonneg.mpr hc)]
  have z := log_le_sub_one_of_pos (show (0:ℝ)<2 by norm_num)
  unfold unitGap
  linarith only [w,k,mul_le_mul_of_nonneg_left z (sub_nonneg.mpr h)]

theorem gap_small {x : ℝ} (hx : 0 ≤ x) (hc : x ≤ 1/2) : 0 ≤ gap x := by
  have e : unitGap (1/2) = 0 := by
    simp [unitGap,one_div]
    ring
  have h := compare_gap hx hc le_rfl
  simpa only [e,mul_zero] using h

theorem sum_gap (r : Row v j) : 0 ≤ ∑ i, gap (v i) := by
  classical
  rcases le_total (v j) (1/2) with h|h
  · exact sum_nonneg (fun i _ => gap_small (r.nn i) ((r.peak i).trans h))
  have s : ∑ i ∈ univ.erase j, v i = 1 - v j := by
    rw [sum_erase_eq_sub (mem_univ j),r.mass]
  have rest : gap (1-v j) ≤ ∑ i ∈ univ.erase j, gap (v i) := by
    calc
      _ = ∑ i ∈ univ.erase j, v i * unitGap (1-v j) := by
        rw [← sum_mul,s,gap_eq]
      _ ≤ _ := by
        apply sum_le_sum
        intro i hi
        exact compare_gap (r.nn i) (s ▸ single_le_sum (f := v) (fun k _ => r.nn k) hi)
          (by linarith)
  rw [← add_sum_erase _ _ (mem_univ j)]
  have h₁ := (peak_range r).2
  have b := (EntropyFrontier.baseline (2*v j-1) ⟨by linarith,by linarith⟩).1
  rw [EntropyFrontier.G, show (1+(2*v j-1))/2 = v j by ring,
    binEntropy_eq_negMulLog_add_negMulLog_one_sub] at b
  suffices z : 0 ≤ gap (v j) + gap (1-v j) from z.trans (add_le_add le_rfl rest)
  unfold gap
  linarith only [b]

theorem collision (r : Row v j) : 2*(1-∑ i, v i ^ 2) ≤ bits v := by
  have h := sum_gap r
  unfold gap at h
  rw [sum_sub_distrib,← sum_mul,← mul_sum,sum_sub_distrib,r.mass] at h
  rw [bits,le_div_iff₀ (log_pos (by norm_num))]
  exact sub_nonneg.mp h

#print axioms gap_eq
#print axioms compare_gap
#print axioms gap_small
#print axioms sum_gap
#print axioms collision

#print axioms cap
#print axioms minEntropy
#print axioms binary
#print axioms peak_range
#print axioms small_peak
#print axioms large_peak
#print axioms square
#print axioms linear
#print axioms equality_shape
end Modal
end
