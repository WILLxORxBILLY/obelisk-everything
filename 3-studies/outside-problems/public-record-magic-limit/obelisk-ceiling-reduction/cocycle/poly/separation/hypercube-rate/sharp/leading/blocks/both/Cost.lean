import Walsh
open Filter Topology Finset
noncomputable section
namespace Cube.Both

def ratio (s : ℝ) := (1+3*s)/(1+2*s)
def threshold (s : ℝ) := s^2 * Real.log (ratio s) / 4
def scale (n : ℕ) := ((n:ℝ)+1)^3 / volume n

lemma thresholdPos (s : ℝ) (hs : 0 < s) : 0 < threshold s := by
  have p : 1 < ratio s := by unfold ratio; rw [lt_div_iff₀ (by positivity)]; linarith
  unfold threshold
  have := Real.log_pos p
  positivity
lemma scalePos (n : ℕ) : 0 < scale n := by unfold scale volume; positivity
theorem scaleZero : Tendsto scale atTop (𝓝 0) := by
  have a := (tendsto_pow_const_div_const_pow_of_one_lt 3 (by norm_num : (1:ℝ)<2)).comp
    (tendsto_add_atTop_nat 1)
  unfold scale
  simpa [Function.comp_def,volume,X,Dim,Fintype.card_fun] using a

lemma pBound (n : ℕ) : productValue n ≤ 1 := by
  unfold productValue
  apply pow_le_one₀ (by positivity)
  rw [Real.sqrt_le_iff]
  exact ⟨by norm_num,by have : 0 ≤ 1/((n:ℝ)+1) := by positivity
                        linarith⟩

lemma round (n : ℕ) (s : ℝ) (h : 2*scale n ≤ s^2) :
    ∃ p : ℕ, 2*((2^p:ℕ):ℝ)*((n:ℝ)+1)^3 ≤ volume n*s^2 ∧
      s^2/4 ≤ ((2^p:ℕ):ℝ)*scale n := by
  have a := scalePos n
  have u : 1 ≤ s^2/(2*scale n) := (le_div_iff₀ (by positivity)).mpr (by simpa)
  obtain ⟨p,b,c⟩ := exists_nat_pow_near u (by norm_num : (1:ℝ)<2)
  rw [le_div_iff₀ (by positivity)] at b
  rw [div_lt_iff₀ (by positivity),pow_succ (2:ℝ) p] at c
  refine ⟨p,?_,?_⟩
  · have z : 2*(2:ℝ)^p*scale n ≤ s^2 := by linarith
    unfold scale at z
    rw [← mul_div_assoc,div_le_iff₀ (by unfold volume; positivity),mul_comm (s^2)] at z
    simpa using z
  · push_cast
    linarith

variable {A : Type} [Fintype A]
theorem barrier (n : ℕ) (v : Ket (Dim n)) (hv : ‖v‖ = 1)
    (u : A → Ket (Dim n)) (hu : ∀ a, branch (u a))
    (b : A → ℂ) (mix : v = ∑ a, b a • u a)
    (s : ℝ) (hs : 0 < s) (size : 2*scale n ≤ s^2)
    (gain : productValue n + 3*s ≤ root n * payoff (edges (Dim n)) v) :
    threshold s ≤ scale n * Real.log (∑ a, ‖b a‖) := by
  obtain ⟨p,c,d⟩ := round n s size
  have a := exponentialCost n v hv u hu b mix p s hs c gain
  have q : 1 < ratio s := by unfold ratio; rw [lt_div_iff₀ (by positivity)]; linarith
  have hp : 0 ≤ productValue n := by unfold productValue; positivity
  have comp : ratio s ≤ (productValue n+3*s)/(productValue n+2*s) := by
    unfold ratio
    rw [div_le_div_iff₀ (by positivity) (by positivity)]
    nlinarith [mul_le_mul_of_nonneg_right (pBound n) hs.le]
  have l := Real.log_le_log (pow_pos (zero_lt_one.trans q) (2^p))
    ((pow_le_pow_left₀ (zero_lt_one.trans q).le comp _).trans a)
  rw [Real.log_pow] at l
  unfold threshold
  have m := mul_le_mul_of_nonneg_right d (Real.log_pos q).le
  linarith only [m,mul_le_mul_of_nonneg_left l (scalePos n).le]

def fits {D : Type} [DecidableEq D] [Fintype D] (L : ℝ) (v : Ket D) : Prop :=
  ∃ (A : Type) (_inst : Fintype A) (u : A → Ket D) (b : A → ℂ),
    (∀ a, branch (u a)) ∧ v = ∑ a, b a • u a ∧ (∑ a, ‖b a‖) ≤ L

theorem eventualBound (L : ℕ → ℝ)
    (slow : Tendsto (fun n => scale n * Real.log (L n)) atTop (𝓝 0))
    (s : ℝ) (hs : 0 < s) :
    ∀ᶠ n in atTop, ∀ v : Ket (Dim n), ‖v‖ = 1 → fits (L n) v →
      root n * payoff (edges (Dim n)) v < productValue n + 3*s := by
  have a : Tendsto (fun n => 2*scale n) atTop (𝓝 0) := by simpa using scaleZero.const_mul 2
  filter_upwards [a.eventually (gt_mem_nhds (pow_pos hs 2)),
    slow.eventually (gt_mem_nhds (thresholdPos s hs))] with n ha h
  rintro v hv ⟨B,inst,u,b,hu,mix,le⟩
  by_contra! g
  have pos : 0 < ∑ a, ‖b a‖ := by
    by_contra! m
    have z (i) : b i = 0 := norm_eq_zero.mp (le_antisymm
      ((single_le_sum (s := univ) (f := fun i => ‖b i‖) (fun _ _ => norm_nonneg _)
        (mem_univ i)).trans m) (norm_nonneg _))
    simp [mix,z] at hv
  have w := barrier n v hv u hu b mix s hs (le_of_lt ha) g
  exact (not_le_of_gt h) (w.trans
    (mul_le_mul_of_nonneg_left (Real.log_le_log pos le) (scalePos n).le))
end Cube.Both
