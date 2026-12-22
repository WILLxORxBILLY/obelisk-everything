import Tie

/-! No transition rule for a separate direct observer is used. -/
namespace RelationalEntropy
open Pooled Balance Real
open ObeliskV6.Analysis.Information
noncomputable section

def bits (p : ℝ) := binEntropy p / log 2
theorem max_bit (p : ℝ) : bits p = 1 ↔ p = 1/2 := by
  rw [bits,div_eq_iff (log_pos (by norm_num : (1:ℝ) < 2)).ne',one_mul,binEntropy_eq_log_two]
  rw [one_div]

/-- On an observed record of sign pairs, disagreement has one bit exactly
when the two columns are orthogonal for the empirical inner product. -/
theorem signs {ι : Type} [Fintype ι] (u v : ι → ℝ)
    (h : ∀ i, u i * v i = 1 ∨ u i * v i = -1)
    (w : ι → ℝ) (hw : ∑ i, w i = 1) (hn : ∀ i, 0 ≤ w i) :
    let q := ∑ i, w i * (if u i * v i = -1 then (1:ℝ) else 0)
    0 ≤ q ∧ q ≤ 1 ∧ (bits q = 1 ↔ ∑ i, w i * (u i * v i) = 0) := by
  intro q
  have id : 1 - 2*q = ∑ i, w i * (u i * v i) := by
    nth_rw 1 [← hw]
    unfold q
    rw [Finset.mul_sum,← Finset.sum_sub_distrib]
    apply Finset.sum_congr rfl
    intro i _
    rcases h i with e|e <;> rw [e] <;> norm_num
    ring
  refine ⟨Finset.sum_nonneg (fun i _ => mul_nonneg (hn i) (by split <;> norm_num)), ?_, ?_⟩
  · apply le_trans _ hw.le
    apply Finset.sum_le_sum
    intro i _
    split <;> simp [hn i]
  · rw [max_bit]
    constructor <;> intro k <;> linarith

/-- The three-charge pooled experiment. -/
theorem pooled_max (s t : Ball) :
    bits (comparePair fair s t) = 1 ↔ s.x*t.x + s.y*t.y + s.z*t.z = 0 := by
  rw [max_bit]
  constructor <;> intro h <;> linarith [overlap s t]

theorem distinct_readout :
    bits (Balance.mismatch fair Tie.s Tie.n) = 1 ∧
    bits (Tie.accept true Tie.s Tie.n) < 1 := by
  refine ⟨(max_bit _).mpr Tie.crossed.2.2.2.2.2, ?_⟩
  rw [bits,div_lt_iff₀ (Real.log_pos (by norm_num : (1:ℝ) < 2)),one_mul,
      binEntropy_lt_log_two,Tie.outcomes.2]
  norm_num

def disagree (p : ℝ) := p*(1-p)+(1-p)*p
def recover (q : ℝ) := bits ((1 - Real.sqrt (1 - 2*q))/2)

theorem magnitude (p : ℝ) : Real.sqrt (1 - 2*disagree p) = |2*p-1| := by
  rw [show 1 - 2*disagree p = (2*p-1)^2 by unfold disagree; ring, Real.sqrt_sq_eq_abs]

theorem recover_bits (p : ℝ) : recover (disagree p) = bits p := by
  rw [recover,magnitude]
  rcases abs_cases (2*p-1) with ⟨e,_⟩|⟨e,_⟩
  · rw [e,show (1-(2*p-1))/2 = 1-p by ring,bits,binEntropy_one_sub]; rfl
  · rw [e,show (1- -(2*p-1))/2 = p by ring]

/-- Branch amplitudes in the normalized binary fold. -/
theorem fold_flip (p : ℝ) (lo : 0 ≤ p) (hi : p ≤ 1) :
    let u := Real.sqrt p
    let v := Real.sqrt (1-p)
    (bits p = 1 ↔ u*u + v*(-v) = 0) := by
  intro u v
  have hu : u^2 = p := Real.sq_sqrt lo
  have hv : v^2 = 1-p := Real.sq_sqrt (sub_nonneg.mpr hi)
  rw [max_bit]
  constructor <;> intro h <;> nlinarith

theorem self_rate (s : Ball) :
    FormEntropy.shannon (Real.sqrt (3 - 6 * rate fair s)) = FormEntropy.shannon s.r := by
  rw [radius,Real.sqrt_sq s.lo]

def cost (a : ℝ) := -a * Real.log a / Real.log 2

theorem split_cost (a b : ℝ) (ha : 0 < a) (hb : 0 < b) :
    cost a + cost b = cost (a+b) + (a+b)*recover (disagree (a/(a+b))) := by
  have hp : 0 < a+b := by linarith
  rw [recover_bits,bits,binEntropy,show 1-a/(a+b) = b/(a+b) by field_simp; ring]
  rw [Real.log_inv,Real.log_inv,Real.log_div ha.ne' hp.ne',Real.log_div hb.ne' hp.ne']
  unfold cost
  have h2 : 0 < Real.log 2 := Real.log_pos (by norm_num)
  field_simp
  ring

/-- A binary fold tree after pruning empty leaves. -/
inductive Tree
  | leaf (a : ℝ) (ha : 0 < a)
  | fork (left right : Tree)

def mass : Tree → ℝ
  | .leaf a _ => a
  | .fork u v => mass u + mass v

theorem mass_pos (t : Tree) : 0 < mass t := by
  induction t with
  | leaf a ha => exact ha
  | fork u v hu hv => exact add_pos hu hv

def entropy : Tree → ℝ
  | .leaf a _ => cost a
  | .fork u v => entropy u + entropy v

def fromComparisons : Tree → ℝ
  | .leaf _ _ => 0
  | .fork u v => fromComparisons u + fromComparisons v +
      (mass u + mass v) * recover (disagree (mass u / (mass u + mass v)))

theorem chain (t : Tree) : entropy t = cost (mass t) + fromComparisons t := by
  induction t with
  | leaf a ha => simp [entropy,mass,fromComparisons]
  | fork u v hu hv =>
    simp only [entropy, fromComparisons, mass, hu, hv]
    linarith [split_cost _ _ (mass_pos u) (mass_pos v)]

theorem tree_recovery (t : Tree) (h : mass t = 1) : entropy t = fromComparisons t := by
  rw [chain,h]
  simp [cost]

end
end RelationalEntropy
#print axioms RelationalEntropy.signs
#print axioms RelationalEntropy.pooled_max
#print axioms RelationalEntropy.distinct_readout
#print axioms RelationalEntropy.recover_bits
#print axioms RelationalEntropy.fold_flip
#print axioms RelationalEntropy.self_rate
#print axioms RelationalEntropy.tree_recovery
