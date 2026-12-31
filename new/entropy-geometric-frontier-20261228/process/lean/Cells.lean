import Bridge
import Mathlib.Analysis.SpecialFunctions.BinaryEntropy

noncomputable section
namespace Process
open Finset Marked
set_option autoImplicit false

/-- Entropy of a binary sign with mean t, in nats. -/
def H (t : ℝ) : ℝ := Real.binEntropy ((1 + t) / 2)

theorem H_eq (t : ℝ) : H t = Real.log 2 ↔ t = 0 := by
  rw [H, Real.binEntropy_eq_log_two]
  constructor <;> intro h <;> linarith

variable {I L J A : Type*} [DecidableEq L] (w : I → ℝ) (R : I → L) (Y : I → Bit)

def cell (l : L) (i : I) : ℝ := if R i = l then w i else 0

theorem cell_nonneg (hw : ∀ i, 0 ≤ w i) (l : L) (i : I) : 0 ≤ cell w R l i := by
  unfold cell
  split
  · exact hw i
  · exact le_rfl

section Finite
variable [Fintype I]

def Fair : Prop := ∀ l, mean (cell w R l) Y = 0

def normalized (i : I) : ℝ := w i / ∑ j, w j

theorem normalized_mean : mean (normalized w) Y = mean w Y / (∑ i, w i) := by
  simp only [normalized, mean, div_mul_eq_mul_div, sum_div]

theorem zero_mass (hw : ∀ i, 0 ≤ w i) (h : (∑ i, w i) = 0) : mean w Y = 0 := by
  have empty : ∀ i, w i = 0 := by
    simpa only [mem_univ, forall_const] using
      (sum_eq_zero_iff_of_nonneg (s := univ) (fun i _ => hw i)).mp h
  simp [mean, empty]

theorem occupied_quarter (hw : 0 < ∑ i, w i) :
    (∀ a b, turn (normalized w) Y (turn (normalized w) Y (plane Y a b)) = -plane Y a b)
    ↔ mean w Y = 0 := by
  have n : (∑ i, normalized w i) = 1 := by
    rw [show (∑ i, normalized w i) = (∑ i, w i) / (∑ i, w i) by simp [normalized, sum_div]]
    exact div_self hw.ne'
  rw [quarter _ Y n, normalized_mean, div_eq_zero_iff, or_iff_left hw.ne']

theorem fair_quarter (hw : ∀ i, 0 ≤ w i) :
    Fair w R Y ↔ ∀ l, 0 < ∑ i, cell w R l i →
      ∀ a b, turn (normalized (cell w R l)) Y
        (turn (normalized (cell w R l)) Y (plane Y a b)) = -plane Y a b := by
  constructor
  · intro h l hm
    exact (occupied_quarter _ Y hm).mpr (h l)
  · intro h l
    have nn := cell_nonneg w R hw l
    rcases (sum_nonneg (s := univ) (fun i _ => nn i)).eq_or_lt with he | hp
    · exact zero_mass _ Y nn he.symm
    · exact (occupied_quarter _ Y hp).mp (h l hp)

variable [Fintype L]

/-- Conditional entropy times the original total mass. No normalization of counts is assumed. -/
def entropyMass : ℝ :=
  ∑ l, (∑ i, cell w R l i) * H (mean (normalized (cell w R l)) Y)

theorem total : (∑ l, ∑ i, cell w R l i) = ∑ i, w i := by
  rw [sum_comm]
  simp [cell]

theorem entropy_le (hw : ∀ i, 0 ≤ w i) :
    entropyMass w R Y ≤ (∑ i, w i) * Real.log 2 := by
  unfold entropyMass
  conv_rhs => lhs; rw [← total w R]
  rw [sum_mul]
  exact sum_le_sum (fun l _ => mul_le_mul_of_nonneg_left Real.binEntropy_le_log_two
    (sum_nonneg (fun i _ => cell_nonneg w R hw l i)))

theorem maximum_iff (hw : ∀ i, 0 ≤ w i) :
    entropyMass w R Y = (∑ i, w i) * Real.log 2 ↔ Fair w R Y := by
  have nn (l : L) : 0 ≤ ∑ i, cell w R l i :=
    sum_nonneg (fun i _ => cell_nonneg w R hw l i)
  unfold entropyMass Fair
  rw [← total w R, sum_mul, sum_eq_sum_iff_of_le (fun l _ =>
    mul_le_mul_of_nonneg_left
      (show H (mean (normalized (cell w R l)) Y) ≤ Real.log 2 from Real.binEntropy_le_log_two)
      (nn l))]
  simp only [mem_univ, forall_const]
  apply forall_congr'
  intro l
  by_cases hm : (∑ i, cell w R l i) = 0
  · simp [hm, zero_mass _ Y (cell_nonneg w R hw l) hm]
  · rw [mul_right_inj' hm, H_eq, normalized_mean, div_eq_zero_iff, or_iff_left hm]

/-- Any deterministic function of a fair label stays fair under the same weights. -/
theorem coarsen [DecidableEq J] (g : L → J) (h : Fair w R Y) : Fair w (g ∘ R) Y := by
  intro j
  calc
    _ = ∑ l, if g l = j then mean (cell w R l) Y else 0 := by
      simp only [mean, ite_sum_zero]
      rw [sum_comm]
      simp [cell, Function.comp_apply]
      apply sum_congr rfl
      intro i _
      rw [sum_eq_single (R i)]
      · simp
      · intro l _ hn
        simp [Ne.symm hn]
      · simp
    _ = 0 := by unfold Fair at h; simp [h]
end Finite

section Updates
variable (step : I → A → I) (u : L → A → L)

def Updates : Prop := ∀ i a, R (step i a) = u (R i) a

omit [DecidableEq L] in
theorem descent_iff :
    (∃ u, Updates R step u) ↔ ∀ i j, R i = R j → ∀ a, R (step i a) = R (step j a) := by
  constructor
  · rintro ⟨u, h⟩ i j he a
    rw [h i a, h j a, he]
  · intro h
    classical
    let u (l : L) (a : A) := if hl : ∃ i, R i = l
      then R (step (Classical.choose hl) a) else l
    refine ⟨u, ?_⟩
    intro i a
    have hi : ∃ j, R j = R i := ⟨i, rfl⟩
    dsimp [u]
    rw [dite_eq_left hi]
    exact h i _ (Classical.choose_spec hi).symm a

/-- The policy reads prior pairs (most recent first) and the current public label.
The output retains the first label and every subsequent action and label in time order. -/
def transcript (policy : List (L × A) → L → A) :
    ℕ → List (L × A) → I → L × List (A × L)
  | 0, _, i => (R i, [])
  | n+1, past, i =>
    let a := policy past (R i)
    let t := transcript policy n ((R i, a) :: past) (step i a)
    (R i, (a, t.1) :: t.2)

variable (policy : List (L × A) → L → A)

omit [DecidableEq L] in
theorem public_history (hu : Updates R step u) (n : ℕ) (past : List (L × A)) (i : I) :
    transcript R step policy n past i = transcript id u policy n past (R i) := by
  induction n generalizing past i with
  | zero => rfl
  | succ n ih => simp only [transcript, ih, hu i, id_eq]

theorem history_iff [Fintype I] [Fintype L] [DecidableEq A]
    (hu : Updates R step u) (n : ℕ) :
    Fair w (transcript R step policy n []) Y ↔ Fair w R Y := by
  let g := transcript id u policy n []
  have hg : Function.Injective g := by
    intro l k h
    have hfg := congrArg Prod.fst h
    cases n <;> exact hfg
  have he : transcript R step policy n [] = g ∘ R :=
    funext (public_history R step u policy hu n [])
  rw [he]
  refine ⟨?_, coarsen w R Y g⟩
  intro h l
  have hc : cell w (g ∘ R) (g l) = cell w R l := by
    funext i
    simp [cell, hg.eq_iff]
  rw [← hc]
  exact h _

/-- Test every common action word, equivalently allow the word and its length to depend
on the retained initial label. The weights always belong to the initial states. -/
theorem all_words_iff [Fintype I] :
    (∀ word : List A, Fair w R (fun i => Y (word.foldl step i))) ↔
    (∀ plan : L → List A, Fair w R (fun i => Y ((plan (R i)).foldl step i))) := by
  constructor
  · intro h plan l
    calc
      _ = mean (cell w R l) (fun i => Y ((plan l).foldl step i)) := by
        apply sum_congr rfl
        intro i _
        by_cases hi : R i = l <;> simp [cell, hi]
      _ = 0 := h _ _
  · intro h word
    exact h (fun _ => word)

theorem adaptive_future [Fintype I] [Fintype L] [DecidableEq A]
    (hu : Updates R step u)
    (h : ∀ word : List A, Fair w R (fun i => Y (word.foldl step i))) (n : ℕ) :
    Fair w (transcript R step policy n [])
      (fun i => Y (((transcript R step policy n [] i).2.map Prod.fst).foldl step i)) := by
  rw [history_iff _ _ _ _ _ _ hu n]
  simp only [public_history R step u policy hu]
  exact (all_words_iff w R Y step).mp h
    (fun l => (transcript id u policy n [] l).2.map Prod.fst)

theorem conserved_iff [Fintype I] (hy : ∀ i a, Y (step i a) = Y i) :
    (∀ word : List A, Fair w R (fun i => Y (word.foldl step i))) ↔ Fair w R Y := by
  refine ⟨fun h => h [], fun h word => ?_⟩
  have eq (i : I) : Y (word.foldl step i) = Y i := by
    induction word generalizing i with
    | nil => rfl
    | cons a word ih => exact (ih _).trans (hy i a)
  simp only [eq]
  exact h
end Updates

section Packet
variable [Fintype I] [Fintype L]

def defectMass : ℝ :=
  ∑ l, (∑ i, cell w R l i) * loss (normalized (cell w R l)) Y

theorem defect_gap :
    (∑ i, w i) - defectMass w R Y =
    ∑ l, (∑ i, cell w R l i) * mean (normalized (cell w R l)) Y ^ 2 := by
  unfold defectMass loss
  rw [← total w R, ← sum_sub_distrib]
  apply sum_congr rfl
  intro l _
  ring

theorem defect_maximum (hw : ∀ i, 0 ≤ w i) :
    defectMass w R Y = (∑ i, w i) ↔ Fair w R Y := by
  have nn (l : L) : 0 ≤ ∑ i, cell w R l i :=
    sum_nonneg (fun i _ => cell_nonneg w R hw l i)
  rw [eq_comm, ← sub_eq_zero, defect_gap,
    sum_eq_zero_iff_of_nonneg (fun l _ => mul_nonneg (nn l) (sq_nonneg _))]
  unfold Fair
  simp only [mem_univ, forall_const, mul_eq_zero, sq_eq_zero_iff, normalized_mean,
    div_eq_zero_iff]
  apply forall_congr'
  intro l
  by_cases hm : (∑ i, cell w R l i) = 0
  · simp [hm, zero_mass _ Y (cell_nonneg w R hw l) hm]
  · simp [hm]

/-- With depth fixed to 6/7, the known flat cells contribute zero defect and zero
conditional entropy. The weights here are the original masses on the active part. -/
theorem packet_crossing (hw : ∀ i, 0 ≤ w i) (ha : (∑ i, w i) = 4 / 147) :
    3 * ((6/7)^2 + defectMass w R Y)^2 = 64 * defectMass w R Y ↔
      entropyMass w R Y = (4 / 147) * Real.log 2 := by
  have gap : 0 ≤ (∑ i, w i) - defectMass w R Y := by
    rw [defect_gap]
    exact sum_nonneg (fun l _ => mul_nonneg
      (sum_nonneg (fun i _ => cell_nonneg w R hw l i)) (sq_nonneg _))
  have other : 3 * defectMass w R Y - 2916 / 49 ≠ 0 := by linarith
  have factor (u : ℝ) : 3 * ((6/7)^2 + u)^2 - 64 * u =
      (u - 4/147) * (3 * u - 2916/49) := by ring
  rw [← sub_eq_zero, factor, mul_eq_zero, or_iff_left other, sub_eq_zero, ← ha,
    maximum_iff _ _ _ hw, defect_maximum _ _ _ hw]
end Packet

#print axioms H_eq
#print axioms cell_nonneg
#print axioms normalized_mean
#print axioms zero_mass
#print axioms occupied_quarter
#print axioms fair_quarter
#print axioms total
#print axioms entropy_le
#print axioms maximum_iff
#print axioms coarsen
#print axioms descent_iff
#print axioms public_history
#print axioms history_iff
#print axioms all_words_iff
#print axioms adaptive_future
#print axioms conserved_iff
#print axioms defect_gap
#print axioms defect_maximum
#print axioms packet_crossing
end Process
