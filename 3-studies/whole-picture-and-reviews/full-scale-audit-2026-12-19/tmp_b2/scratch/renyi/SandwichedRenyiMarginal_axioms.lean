import Mathlib.Analysis.MeanInequalities
import Mathlib.Analysis.SpecialFunctions.Pow.Continuity
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Ring

/-!
# Sharp classical Rényi marginal bound

For commuting distributions the Petz and sandwiched Rényi trace powers coincide.
This file treats the classical coordinate expression, using two finite Hölder
inequalities. It includes the real-log consequence on positive traces and a binary
equality witness. It does not formalize the noncommutative theorem.
For the quantum result, see arXiv:2609.05225v2, Theorem 4.1.
-/

set_option autoImplicit false

open scoped BigOperators Topology

namespace SandwichedRenyiMarginal

noncomputable section

variable {A B : Type*} [Fintype A] [Fintype B]

/-- A normalized, nonnegative vector on a finite alphabet. -/
def IsProbability {X : Type*} [Fintype X] (p : X → ℝ) : Prop :=
  (∀ x, 0 ≤ p x) ∧ ∑ x, p x = 1

/-- The second marginal of a joint array, with the first coordinate summed out. -/
def marginal (P : A → B → ℝ) (b : B) : ℝ := ∑ a, P a b

/-- The classical trace power against the product of two reference vectors. -/
def tracePower (α : ℝ) (P : A → B → ℝ) (Q : A → ℝ) (R : B → ℝ) : ℝ :=
  ∑ b, ∑ a, P a b ^ α * (Q a * R b) ^ (1 - α)

private theorem holder_powers {X : Type*} [Fintype X] {α : ℝ}
    (hα : 0 < α) (hα₁ : α < 1) {u v : X → ℝ}
    (hu : ∀ x, 0 ≤ u x) (hv : ∀ x, 0 ≤ v x) :
    ∑ x, u x ^ α * v x ^ (1 - α) ≤ (∑ x, u x) ^ α * (∑ x, v x) ^ (1 - α) := by
  have hβ : 0 < 1 - α := sub_pos.mpr hα₁
  have h := Real.inner_le_Lp_mul_Lq_of_nonneg (s := Finset.univ)
    (f := fun x => u x ^ α) (g := fun x => v x ^ (1 - α))
    (Real.HolderConjugate.inv_one_sub_inv hα hα₁)
    (fun x _ => Real.rpow_nonneg (hu x) _) (fun x _ => Real.rpow_nonneg (hv x) _)
  simpa only [Real.rpow_rpow_inv (hu _) hα.ne', Real.rpow_rpow_inv (hv _) hβ.ne',
    one_div, inv_inv] using h

private def column (α : ℝ) (P : A → B → ℝ) (Q : A → ℝ) (b : B) : ℝ :=
  ∑ a, P a b ^ α * Q a ^ (1 - α)

private theorem tracePower_factor (α : ℝ) (P : A → B → ℝ) {Q : A → ℝ} {R : B → ℝ}
    (hQ : ∀ a, 0 ≤ Q a) (hR : ∀ b, 0 ≤ R b) :
    tracePower α P Q R = ∑ b, column α P Q b * R b ^ (1 - α) := by
  unfold tracePower column
  apply Finset.sum_congr rfl
  intro b _
  simp only [Real.mul_rpow (hQ _) (hR b), Finset.sum_mul, mul_assoc]

/-- If `c ≤ p ^ α`, raising `c` to `1/α` costs at most a factor `p ^ (1-α)`.
This is the conditional-column estimate without division by a possibly zero marginal. -/
private theorem column_power_le {α c p : ℝ} (hα : 0 < α) (hα₁ : α < 1)
    (hc : 0 ≤ c) (hp : 0 ≤ p) (h : c ≤ p ^ α) :
    c ^ α⁻¹ ≤ c * p ^ (1 - α) := by
  have he : 0 ≤ α⁻¹ - 1 := sub_nonneg.mpr (one_lt_inv₀ hα |>.mpr hα₁).le
  have hexp : α * (α⁻¹ - 1) = 1 - α := by
    rw [mul_sub, mul_inv_cancel₀ hα.ne', mul_one]
  calc
    c ^ α⁻¹ = c * c ^ (α⁻¹ - 1) := by
      conv_lhs => rw [show α⁻¹ = 1 + (α⁻¹ - 1) by ring]
      rw [Real.rpow_add_of_nonneg hc zero_le_one he, Real.rpow_one]
    _ ≤ c * (p ^ α) ^ (α⁻¹ - 1) := mul_le_mul_of_nonneg_left (Real.rpow_le_rpow hc h he) hc
    _ = c * p ^ (1 - α) := by rw [← Real.rpow_mul hp, hexp]

/-- The sharp trace-power inequality for every competitor `R`, for all `0 < α < 1`.
Only nonnegativity is needed of `P`; in particular it applies to every joint probability.
Zero coordinates of any of the three inputs are allowed. -/
theorem tracePower_le_marginal_rpow {α : ℝ} (hα : 0 < α) (hα₁ : α < 1)
    {P : A → B → ℝ} {Q : A → ℝ} {R : B → ℝ} (hP : ∀ a b, 0 ≤ P a b)
    (hQ : IsProbability Q) (hR : IsProbability R) :
    tracePower α P Q R ≤ (tracePower α P Q (marginal P)) ^ α := by
  let p := marginal P
  let c := column α P Q
  have hp (b : B) : 0 ≤ p b := Finset.sum_nonneg (fun a _ => hP a b)
  have hc (b : B) : 0 ≤ c b := Finset.sum_nonneg (fun a _ =>
    mul_nonneg (Real.rpow_nonneg (hP a b) _) (Real.rpow_nonneg (hQ.1 a) _))
  have hcol (b : B) : c b ≤ p b ^ α := by
    change (∑ a, P a b ^ α * Q a ^ (1 - α)) ≤ (∑ a, P a b) ^ α
    simpa only [hQ.2, Real.one_rpow, mul_one] using
      holder_powers hα hα₁ (fun a => hP a b) hQ.1
  rw [tracePower_factor α P hQ.1 hR.1, tracePower_factor α P hQ.1 hp]
  change (∑ b, c b * R b ^ (1 - α)) ≤ (∑ b, c b * p b ^ (1 - α)) ^ α
  calc
    (∑ b, c b * R b ^ (1 - α)) ≤ (∑ b, c b ^ α⁻¹) ^ α := by
      have h := holder_powers hα hα₁ (fun b => Real.rpow_nonneg (hc b) α⁻¹) hR.1
      simpa only [Real.rpow_inv_rpow (hc _) hα.ne', hR.2, Real.one_rpow, mul_one] using h
    _ ≤ (∑ b, c b * p b ^ (1 - α)) ^ α :=
      Real.rpow_le_rpow (Finset.sum_nonneg (fun b _ => Real.rpow_nonneg (hc b) _))
        (Finset.sum_le_sum (fun b _ => column_power_le hα hα₁ (hc b) (hp b) (hcol b))) hα.le

/-- The real-valued Rényi formula, used below only when the trace power is positive. -/
def divergence (α : ℝ) (P : A → B → ℝ) (Q : A → ℝ) (R : B → ℝ) : ℝ :=
  Real.log (tracePower α P Q R) / (α - 1)

private theorem divergence_le_of_trace {α x y : ℝ} (hα : 0 < α) (hα₁ : α < 1)
    (hx : 0 < x) (hy : 0 < y) (h : x ≤ y ^ α) :
    Real.log y / (α - 1) ≤ (Real.log x / (α - 1)) / α := by
  have hlog := (Real.le_rpow_iff_log_le hx hy).mp h
  have hd : α - 1 < 0 := sub_neg.mpr hα₁
  apply (le_div_iff₀ hα).2
  rw [mul_comm (_ / _) α, ← mul_div_assoc, le_div_iff_of_neg hd,
    div_mul_cancel₀ _ hd.ne]
  exact hlog

/-- The divergence bound for an arbitrary competitor with positive trace power.
The marginal trace is also positive under that hypothesis. -/
theorem divergence_marginal_le {α : ℝ} (hα : 0 < α) (hα₁ : α < 1)
    {P : A → B → ℝ} {Q : A → ℝ} {R : B → ℝ} (hP : ∀ a b, 0 ≤ P a b)
    (hQ : IsProbability Q) (hR : IsProbability R) (hpos : 0 < tracePower α P Q R) :
    divergence α P Q (marginal P) ≤ divergence α P Q R / α := by
  have h := tracePower_le_marginal_rpow hα hα₁ hP hQ hR
  have hn : 0 ≤ tracePower α P Q (marginal P) :=
    Finset.sum_nonneg (fun b _ => Finset.sum_nonneg (fun a _ =>
      mul_nonneg (Real.rpow_nonneg (hP a b) _)
        (Real.rpow_nonneg (mul_nonneg (hQ.1 a)
          (Finset.sum_nonneg (fun i _ => hP i b))) _)))
  have hp : 0 < tracePower α P Q (marginal P) := by
    by_contra! hz
    have he := le_antisymm hz hn
    rw [he, Real.zero_rpow hα.ne'] at h
    exact (not_lt_of_ge h) hpos
  exact divergence_le_of_trace hα hα₁ hpos hp h

/-- A uniformly distributed bit copied into both coordinates. -/
def copiedBit (a b : Bool) : ℝ := if a = b then 1 / 2 else 0

/-- The point mass at `false`. -/
def pointFalse (b : Bool) : ℝ := if b then 0 else 1

/-- The binary witness is a joint probability in coordinate form. -/
theorem copiedBit_probability :
    (∀ a b, 0 ≤ copiedBit a b) ∧ (∑ b, ∑ a, copiedBit a b) = 1 := by
  constructor
  · intro a b
    cases a <;> cases b <;> norm_num [copiedBit]
  · norm_num [Fintype.sum_bool, copiedBit]

/-- Both reference vectors of the equality witness are valid probabilities. -/
theorem pointFalse_probability : IsProbability pointFalse := by
  constructor
  · intro b
    cases b <;> norm_num [pointFalse]
  · norm_num [Fintype.sum_bool, pointFalse]

private theorem copiedBit_marginal (b : Bool) : marginal copiedBit b = (1 / 2 : ℝ) := by
  cases b <;> norm_num [marginal, Fintype.sum_bool, copiedBit]

/-- The trace power at the marginal is `1/2`; at the point competitor it is
`(1/2)^α`. In particular, the universal trace-power bound is attained. -/
theorem copiedBit_tracePowers {α : ℝ} (hα : 0 < α) (hα₁ : α < 1) :
    tracePower α copiedBit pointFalse (marginal copiedBit) = 1 / 2 ∧
      tracePower α copiedBit pointFalse pointFalse = (1 / 2 : ℝ) ^ α := by
  have hβ : 1 - α ≠ 0 := (sub_pos.mpr hα₁).ne'
  constructor
  · simp only [tracePower, Fintype.sum_bool, copiedBit, pointFalse, copiedBit_marginal,
      Bool.false_eq_true, ↓reduceIte, mul_zero, zero_mul, one_mul,
      Real.zero_rpow hα.ne', Real.zero_rpow hβ, zero_add]
    rw [← Real.rpow_add (by norm_num : (0 : ℝ) < 1 / 2),
      show α + (1 - α) = 1 by ring, Real.rpow_one]
  · simp only [tracePower, Fintype.sum_bool, copiedBit, pointFalse, Bool.false_eq_true,
      ↓reduceIte, mul_zero, zero_mul, one_mul, Real.one_rpow,
      Real.zero_rpow hα.ne', Real.zero_rpow hβ, zero_add, mul_one]

/-- The copied bit attains the divergence ratio `1/α` at a strictly positive
competitor divergence, so no smaller factor works uniformly for these alphabets. -/
theorem copiedBit_divergence_sharp {α : ℝ} (hα : 0 < α) (hα₁ : α < 1) :
    0 < divergence α copiedBit pointFalse pointFalse ∧
    divergence α copiedBit pointFalse (marginal copiedBit) =
      divergence α copiedBit pointFalse pointFalse / α := by
  obtain ⟨hm, hr⟩ := copiedBit_tracePowers hα hα₁
  unfold divergence
  rw [hm, hr, Real.log_rpow (by norm_num : (0 : ℝ) < 1 / 2)]
  constructor
  · exact div_pos_of_neg_of_neg (mul_neg_of_pos_of_neg hα (Real.log_neg (by norm_num) (by norm_num)))
      (sub_neg.mpr hα₁)
  · field_simp [hα.ne', (sub_neg.mpr hα₁).ne]

/-- The point competitor attains the greatest trace among all binary competitors. -/
theorem copiedBit_trace_maximum {α : ℝ} (hα : 0 < α) (hα₁ : α < 1)
    {R : Bool → ℝ} (hR : IsProbability R) :
    tracePower α copiedBit pointFalse R ≤ tracePower α copiedBit pointFalse pointFalse := by
  obtain ⟨hm, hr⟩ := copiedBit_tracePowers hα hα₁
  rw [hr, ← hm]
  exact tracePower_le_marginal_rpow hα hα₁ copiedBit_probability.1 pointFalse_probability hR

private theorem tracePower_continuous {α : ℝ} (hα : 0 ≤ α) (hβ : 0 ≤ 1 - α)
    {P : ℝ → A → B → ℝ} {Q : ℝ → A → ℝ} {R : ℝ → B → ℝ}
    (hP : ∀ a b, Continuous (fun t => P t a b))
    (hQ : ∀ a, Continuous (fun t => Q t a)) (hR : ∀ b, Continuous (fun t => R t b)) :
    Continuous (fun t => tracePower α (P t) (Q t) (R t)) :=
  continuous_finsetSum _ fun b _ => continuous_finsetSum _ fun a _ =>
    ((Real.continuous_rpow_const hα).comp (hP a b)).mul
      ((Real.continuous_rpow_const hβ).comp ((hQ a).mul (hR b)))

private def mix (t c x : ℝ) : ℝ := (1 - t) * x + t * c

private theorem mix_continuous (c x : ℝ) : Continuous (fun t => mix t c x) :=
  ((continuous_const.sub continuous_id).mul continuous_const).add
    (continuous_id.mul continuous_const)

private theorem mix_pos {t c x : ℝ} (ht : 0 < t) (ht₁ : t < 1) (hc : 0 < c)
    (hx : 0 ≤ x) : 0 < mix t c x :=
  add_pos_of_nonneg_of_pos (mul_nonneg (sub_nonneg.mpr ht₁.le) hx) (mul_pos ht hc)

/-- Even when the joint law and both reference vectors are strictly positive,
every factor smaller than `1/α` fails. The witness is a uniform perturbation
of the copied bit and point masses. -/
theorem fullSupport_sharp {α k : ℝ} (hα : 0 < α) (hα₁ : α < 1) (hk : k < α⁻¹) :
    ∃ (P : Bool → Bool → ℝ) (Q R : Bool → ℝ),
      (∀ a b, 0 < P a b) ∧ (∑ b, ∑ a, P a b) = 1 ∧
      IsProbability Q ∧ (∀ a, 0 < Q a) ∧ IsProbability R ∧ (∀ b, 0 < R b) ∧
      0 < tracePower α P Q R ∧ 0 < tracePower α P Q (marginal P) ∧
      k * divergence α P Q R < divergence α P Q (marginal P) := by
  let P (t : ℝ) (a b : Bool) := mix t (1 / 4) (copiedBit a b)
  let Q (t : ℝ) (a : Bool) := mix t (1 / 2) (pointFalse a)
  let x (t : ℝ) := tracePower α (P t) (Q t) (Q t)
  let y (t : ℝ) := tracePower α (P t) (Q t) (marginal (P t))
  have hx : Continuous x := tracePower_continuous hα.le (sub_nonneg.mpr hα₁.le)
    (fun _ _ => mix_continuous _ _) (fun _ => mix_continuous _ _) (fun _ => mix_continuous _ _)
  have hy : Continuous y := tracePower_continuous hα.le (sub_nonneg.mpr hα₁.le)
    (fun _ _ => mix_continuous _ _) (fun _ => mix_continuous _ _)
    (fun _ => continuous_finsetSum _ fun _ _ => mix_continuous _ _)
  have hP₀ : P 0 = copiedBit := by
    funext a b
    simp [P, mix]
  have hQ₀ : Q 0 = pointFalse := by
    funext a
    simp [Q, mix]
  obtain ⟨hm, hr⟩ := copiedBit_tracePowers hα hα₁
  have hx₀ : 0 < x 0 := by
    simpa only [x, hP₀, hQ₀, hr] using Real.rpow_pos_of_pos (by norm_num : (0 : ℝ) < 1 / 2) α
  have hy₀ : 0 < y 0 := by
    norm_num [y, hP₀, hQ₀, hm]
  have hgap : k * divergence α (P 0) (Q 0) (Q 0) < divergence α (P 0) (Q 0) (marginal (P 0)) := by
    obtain ⟨hpos, heq⟩ := copiedBit_divergence_sharp hα hα₁
    rw [hP₀, hQ₀, heq, div_eq_mul_inv]
    rw [mul_comm k]
    exact mul_lt_mul_of_pos_left hk hpos
  have hxlog : ContinuousAt (fun t => k * (Real.log (x t) / (α - 1))) 0 :=
    continuousAt_const.mul ((hx.continuousAt.log hx₀.ne').div_const _)
  have hylog : ContinuousAt (fun t => Real.log (y t) / (α - 1)) 0 :=
    (hy.continuousAt.log hy₀.ne').div_const _
  have hevent : ∀ᶠ t in 𝓝 (0 : ℝ), 0 < x t ∧ 0 < y t ∧
      k * divergence α (P t) (Q t) (Q t) < divergence α (P t) (Q t) (marginal (P t)) :=
    (continuousAt_const.eventually_lt hx.continuousAt hx₀).and
      ((continuousAt_const.eventually_lt hy.continuousAt hy₀).and (hxlog.eventually_lt hylog hgap))
  obtain ⟨ε, hε, hball⟩ := Metric.eventually_nhds_iff.mp hevent
  let t := min (ε / 2) (1 / 2)
  have ht : 0 < t := lt_min (by linarith) (by norm_num)
  have ht₁ : t < 1 := (min_le_right _ _).trans_lt (by norm_num)
  have htε : dist t 0 < ε := by
    rw [Real.dist_eq, sub_zero, abs_of_pos ht]
    exact (min_le_left _ _).trans_lt (by linarith)
  have hQpos (a : Bool) : 0 < Q t a := mix_pos ht ht₁ (by norm_num) (pointFalse_probability.1 a)
  have hQprob : IsProbability (Q t) := by
    refine ⟨fun a => (hQpos a).le, ?_⟩
    norm_num [Fintype.sum_bool, Q, mix, pointFalse]
    ring
  refine ⟨P t, Q t, Q t, fun a b => mix_pos ht ht₁ (by norm_num) (copiedBit_probability.1 a b),
    ?_, hQprob, hQpos, hQprob, hQpos, hball htε⟩
  norm_num [Fintype.sum_bool, P, mix, copiedBit]
  ring

#print axioms tracePower_le_marginal_rpow
#print axioms divergence_marginal_le
#print axioms copiedBit_probability
#print axioms pointFalse_probability
#print axioms copiedBit_tracePowers
#print axioms copiedBit_divergence_sharp
#print axioms copiedBit_trace_maximum
#print axioms fullSupport_sharp

end

end SandwichedRenyiMarginal


#print axioms SandwichedRenyiMarginal.tracePower_le_marginal_rpow
#print axioms SandwichedRenyiMarginal.divergence_marginal_le
#print axioms SandwichedRenyiMarginal.copiedBit_probability
#print axioms SandwichedRenyiMarginal.pointFalse_probability
#print axioms SandwichedRenyiMarginal.copiedBit_tracePowers
#print axioms SandwichedRenyiMarginal.copiedBit_divergence_sharp
#print axioms SandwichedRenyiMarginal.copiedBit_trace_maximum
#print axioms SandwichedRenyiMarginal.fullSupport_sharp
