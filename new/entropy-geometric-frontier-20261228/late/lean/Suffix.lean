import Mathlib.Analysis.InnerProductSpace.Basic
import Mathlib.Analysis.SpecialFunctions.Sqrt
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

noncomputable section
namespace Late
open Real Finset
open scoped RealInnerProductSpace
set_option autoImplicit false
variable {ι σ Y H : Type*} [Fintype ι] [Fintype σ] [Fintype Y]
  [NormedAddCommGroup H] [InnerProductSpace ℝ H]

/-- The entries of v include the source weight (probability, not amplitude).
    Real inner products on a complex space use its realification. -/
def gram (v : ι → Y → H) (i j : ι) : ℝ := ∑ y, ⟪v i y,v j y⟫
def score (v : ι → Y → H) (s : Finset ι) : ℝ :=
  ∑ y, ‖∑ i ∈ s, v i y‖^2
def energy (v : ι → Y → H) (i : ι) : ℝ := ∑ y, ‖v i y‖^2
def compatible (r : ι → σ) (v : ι → Y → H) : Prop :=
  ∀ i j, i ≠ j → r i = r j → gram v i j = 0

omit [Fintype ι] in
theorem expanded (v : ι → Y → H) (s : Finset ι) :
    score v s = ∑ i ∈ s, ∑ j ∈ s, gram v i j := by
  simp only [score, ← real_inner_self_eq_norm_sq, sum_inner]
  simp only [inner_sum, gram]
  rw [sum_comm]
  exact sum_congr rfl (fun _ _ => sum_comm)

omit [Fintype ι] [Fintype σ] in
theorem common_suffix {G : Type*} [NormedAddCommGroup G] [InnerProductSpace ℝ G]
    (r : ι → σ) (v : ι → Y → H)
    (L : σ → (Y → H) → G)
    (hL : ∀ c x z, ⟪L c x,L c z⟫ = ∑ y, ⟪x y,z y⟫)
    (out : ∀ i j, i ≠ j → ⟪L (r i) (v i), L (r j) (v j)⟫ = 0) :
    compatible r v := by
  intro i j hij same
  specialize out i j hij
  rw [same, hL] at out
  exact out

omit [Fintype ι] [Fintype σ] in
theorem pythagoras (r : ι → σ) (v : ι → Y → H)
    (ok : compatible r v) (s : Finset ι) (hs : ∀ i ∈ s, ∀ j ∈ s, r i = r j) :
    score v s = ∑ i ∈ s, energy v i := by
  rw [expanded]
  refine sum_congr rfl fun i hi => ?_
  rw [sum_eq_single_of_mem i hi]
  · simp only [gram, energy, real_inner_self_eq_norm_sq]
  · intro j hj ne
    exact ok i j (Ne.symm ne) (hs i hi j hj)

theorem triangle (v : ι → Y → H) :
    score v univ ≤ (∑ i, √(energy v i))^2 := by
  rw [expanded, pow_two, sum_mul]
  refine sum_le_sum fun i _ => ?_
  rw [mul_sum]
  refine sum_le_sum fun j _ => ?_
  have h := (sum_mul_sq_le_sq_mul_sq univ (fun y => ‖v i y‖) (fun y => ‖v j y‖))
  refine le_trans (sum_le_sum fun y _ => real_inner_le_norm (v i y) (v j y)) ?_
  have t := Real.le_sqrt_of_sq_le h
  rw [Real.sqrt_mul (by positivity)] at t
  exact t

variable [DecidableEq σ]
def grouped (r : ι → σ) (v : ι → Y → H) (c : σ) (y : Y) :=
  ∑ i with r i = c, v i y

theorem suffix_bound (r : ι → σ) (v : ι → Y → H)
    (ok : compatible r v) :
    score v univ ≤ (∑ c, √(∑ i with r i = c, energy v i))^2 := by
  have total : score v univ = score (grouped r v) univ := by
    simp only [score, grouped, sum_fiberwise]
  have layer (c : σ) : energy (grouped r v) c = ∑ i with r i = c, energy v i := by
    apply pythagoras r v ok
    intro i hi j hj
    exact (mem_filter.mp hi).2.trans (mem_filter.mp hj).2.symm
  rw [total]
  simpa only [layer] using triangle (grouped r v)

theorem count_bound (r : ι → σ) (v : ι → Y → H)
    (ok : compatible r v) :
    score v univ ≤ (Fintype.card σ : ℝ) * ∑ i, energy v i := by
  refine (suffix_bound r v ok).trans ?_
  have h := sum_mul_sq_le_sq_mul_sq univ (fun _ : σ => (1 : ℝ))
    (fun c => √(∑ i with r i = c, energy v i))
  have hs (c : σ) : 0 ≤ (∑ i with r i = c, energy v i) := by
    unfold energy
    positivity
  simpa only [one_mul, one_pow, sum_const, card_univ, nsmul_eq_mul, mul_one,
    sq_sqrt (hs _), sum_fiberwise] using h

theorem issued_bound (r : ι → σ) (v : ι → Y → H)
    (ok : ∀ i j, i ≠ j → r i = r j → ∀ y, ⟪v i y,v j y⟫ = 0) :
    score v univ ≤ ∑ y, (∑ c, √(∑ i with r i = c, ‖v i y‖^2))^2 := by
  refine sum_le_sum fun y _ => ?_
  have h : compatible r (fun i (_ : Unit) => v i y) := by
    intro i j ne same
    simp [gram, ok i j ne same]
  simpa [score, energy] using suffix_bound _ _ h

def mass (a : ι → Y → ℝ) (i j : ι) : ℝ := ∑ y, a i y * a j y
def ideal (a : ι → Y → ℝ) : ℝ := ∑ y, (∑ i, a i y)^2

theorem ideal_expand (a : ι → Y → ℝ) : ideal a = ∑ i, ∑ j, mass a i j := by
  simp only [ideal, pow_two, sum_mul]
  simp only [mul_sum, mass]
  rw [sum_comm]
  exact sum_congr rfl fun _ _ => sum_comm

omit [Fintype ι] in
theorem gram_le (a : ι → Y → ℝ) (v : ι → Y → H)
    (norms : ∀ i y, ‖v i y‖ = a i y) (i j : ι) :
    gram v i j ≤ mass a i j := by
  refine sum_le_sum fun y _ => ?_
  rw [← norms, ← norms]
  exact real_inner_le_norm _ _

variable [DecidableEq ι]
def penalty (r : ι → σ) (a : ι → Y → ℝ) : ℝ :=
  ∑ i, ∑ j, if i ≠ j ∧ r i = r j then mass a i j else 0

omit [Fintype σ] in
theorem price (r : ι → σ) (a : ι → Y → ℝ) (v : ι → Y → H)
    (ok : compatible r v) (norms : ∀ i y, ‖v i y‖ = a i y) :
    score v univ + penalty r a ≤ ideal a := by
  rw [expanded, penalty, ideal_expand, ← sum_add_distrib]
  refine sum_le_sum fun i _ => ?_
  rw [← sum_add_distrib]
  refine sum_le_sum fun j _ => ?_
  by_cases h : i ≠ j ∧ r i = r j
  · rw [ite_eq_left h, ok i j h.1 h.2, zero_add]
  · rw [ite_eq_right h, add_zero]
    exact gram_le a v norms i j

omit [Fintype σ] in
theorem strict_price (r : ι → σ) (a : ι → Y → ℝ) (v : ι → Y → H)
    (ok : compatible r v) (norms : ∀ i y, ‖v i y‖ = a i y)
    (i j : ι) (ne : i ≠ j) (same : r i = r j) (y : Y)
    (hi : 0 < a i y) (hj : 0 < a j y) :
    score v univ < ideal a := by
  have nonneg (i : ι) (y : Y) : 0 ≤ a i y := (norms i y) ▸ norm_nonneg _
  have col (i j : ι) : 0 ≤ mass a i j :=
    sum_nonneg fun k _ => mul_nonneg (nonneg i k) (nonneg j k)
  have pen : 0 < penalty r a := by
    refine sum_pos' (fun k _ => sum_nonneg fun l _ => ?_)
      ⟨i, mem_univ _, sum_pos' (fun l _ => ?_) ⟨j, mem_univ _, ?_⟩⟩
    · split
      · exact col k l
      · exact le_rfl
    · split
      · exact col i l
      · exact le_rfl
    · rw [ite_eq_left ⟨ne, same⟩]
      exact sum_pos' (fun k _ => mul_nonneg (nonneg i k) (nonneg j k))
        ⟨y, mem_univ _, mul_pos hi hj⟩
  exact lt_of_lt_of_le (lt_add_of_pos_right _ pen) (price r a v ok norms)

/-- A fixed suffix must distinguish every pair in each nonzero column. -/
def separates (r : ι → σ) (a : ι → Y → ℝ) : Prop :=
  ∀ i j, i ≠ j → r i = r j → ∀ y, 0 < a i y → 0 < a j y → False

omit [Fintype σ] in
theorem attainment_forces_separation (r : ι → σ) (a : ι → Y → ℝ) (v : ι → Y → H)
    (ok : compatible r v) (norms : ∀ i y, ‖v i y‖ = a i y)
    (eq : score v univ = ideal a) : separates r a := by
  intro i j ne same y hi hj
  exact (strict_price r a v ok norms i j ne same y hi hj).ne eq

omit [Fintype σ] [DecidableEq σ] [DecidableEq ι] in
theorem clean (r : ι → σ) (a : ι → Y → ℝ)
    (ha : ∀ i y, 0 ≤ a i y) (sep : separates r a) :
    compatible r a ∧ (∀ i y, ‖a i y‖ = a i y) ∧ score a univ = ideal a := by
  refine ⟨?_, fun i y => (Real.norm_eq_abs _).trans (abs_of_nonneg (ha i y)), ?_⟩
  · intro i j ne same
    refine sum_eq_zero fun y _ => ?_
    rcases (ha i y).eq_or_lt with zero | hi
    · rw [← zero, inner_zero_left]
    rcases (ha j y).eq_or_lt with zero | hj
    · rw [← zero, inner_zero_right]
    exact False.elim (sep i j ne same y hi hj)
  · simp only [score, ideal, Real.norm_eq_abs, sq_abs]

omit [Fintype σ] in
theorem criterion (r : ι → σ) (a : ι → Y → ℝ) (ha : ∀ i y, 0 ≤ a i y) :
    separates r a ↔ ∃ v : ι → Y → ℝ,
      compatible r v ∧ (∀ i y, ‖v i y‖ = a i y) ∧ score v univ = ideal a := by
  constructor
  · exact fun h => ⟨a, clean r a ha h⟩
  · rintro ⟨v, C, n, s⟩
    exact attainment_forces_separation _ _ _ C n s

-- Two scalar inequalities from Report 34, Receipt.lean.
def flipOverlap (ε : ℝ) : ℝ := 2 * √(ε*(1-ε))

/-- The two-outcome affinity identity with a nonnegative remainder. -/
theorem gap (p q : ℝ) (p0 : 0 ≤ p) (p1 : p ≤ 1) (q0 : 0 ≤ q) (q1 : q ≤ 1) :
    (√p*√q + √(1-p)*√(1-q))^2 + (p-q)^2 +
    (√p*√(1-p) - √q*√(1-q))^2 = 1 := by
  rw [add_sq, sub_sq (√p * √(1-p))]
  simp only [mul_pow, sq_sqrt p0, sq_sqrt q0, sq_sqrt (sub_nonneg.mpr p1),
    sq_sqrt (sub_nonneg.mpr q1)]
  ring

theorem cross (ε p q : ℝ) (ε0 : 0 ≤ ε) (ε1 : ε ≤ 1/2)
    (p1 : p ≤ 1) (q0 : 0 ≤ q) (hp : 1-ε ≤ p) (hq : q ≤ ε) :
    √p*√q + √(1-p)*√(1-q) ≤ flipOverlap ε := by
  have a := gap p q (by linarith) p1 q0 (by linarith)
  have b : (1-2*ε)^2 ≤ (p-q)^2 := pow_le_pow_left₀ (by linarith) (by linarith) 2
  have c : (√p*√q + √(1-p)*√(1-q))^2 ≤ (2 * √(ε*(1-ε)))^2 := by
    rw [mul_pow 2, sq_sqrt (mul_nonneg ε0 (show 0 ≤ 1-ε by linarith))]
    linarith [sq_nonneg (√p*√(1-p) - √q*√(1-q))]
  have d := Real.le_sqrt_of_sq_le c
  rwa [Real.sqrt_sq (by positivity)] at d

/- A permanently issued sign, with the true sign supplied again at final service.
    The two suffixes have equal squared input weight L. -/
omit [DecidableEq ι] in
theorem issued_sign (r : ι → Bool) (v : ι → Bool → H)
    (ok : ∀ i j, i ≠ j → r i = r j → ∀ y, ⟪v i y,v j y⟫ = 0)
    (L ε p q : ℝ) (hL : 0 ≤ L) (hε : 0 ≤ ε) (hε' : ε ≤ 1/2)
    (hp : 1-ε ≤ p) (hp' : p ≤ 1) (hq : 0 ≤ q) (hq' : q ≤ ε)
    (ht : ∀ y, (∑ i with r i = true, ‖v i y‖^2) = L * (if y then p else 1-p))
    (hf : ∀ y, (∑ i with r i = false, ‖v i y‖^2) = L * (if y then q else 1-q)) :
    score v univ ≤ 2 * L * (1 + flipOverlap ε) := by
  apply (issued_bound r v ok).trans
  simp only [Fintype.sum_bool, ht, hf, Bool.false_eq_true, ite_true, ite_false, Real.sqrt_mul hL]
  have cx := cross ε p q hε hε' hp' hq hp hq'
  have t : (√p+√q)^2 + (√(1-p)+√(1-q))^2 ≤ 2 * (1 + flipOverlap ε) := by
    rw [add_sq, add_sq (√(1-p)), sq_sqrt (show 0 ≤ p by linarith), sq_sqrt hq,
      sq_sqrt (sub_nonneg.mpr hp'), sq_sqrt (show 0 ≤ 1-q by linarith)]
    linarith
  rw [← mul_add, ← mul_add, mul_pow, mul_pow, sq_sqrt hL, ← mul_add]
  exact (mul_le_mul_of_nonneg_left t hL).trans_eq (by ring)

end Late
#print axioms Late.expanded
#print axioms Late.common_suffix
#print axioms Late.pythagoras
#print axioms Late.triangle
#print axioms Late.suffix_bound
#print axioms Late.count_bound
#print axioms Late.issued_bound
#print axioms Late.ideal_expand
#print axioms Late.gram_le
#print axioms Late.price
#print axioms Late.strict_price
#print axioms Late.attainment_forces_separation
#print axioms Late.clean
#print axioms Late.criterion
#print axioms Late.gap
#print axioms Late.cross
#print axioms Late.issued_sign
