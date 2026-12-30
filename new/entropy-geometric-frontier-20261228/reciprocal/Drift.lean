import Mathlib.Analysis.SpecificLimits.Basic
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Positivity

/-!
   A generation consists of two independent fresh draws on the same law.
   The branches below are conditional ensembles. Their iteration assumes
   independent copies of the last ensemble. It does not execute a selector.
   The positive support is the index type I.
-/
set_option autoImplicit false
noncomputable section
namespace Drift
open Finset Filter Topology
variable {I : Type*} [Fintype I]

def Law (p : I → ℝ) : Prop := (∀ i, 0 < p i) ∧ ∑ i, p i = 1

def collision (p : I → ℝ) : ℝ := ∑ i, p i ^ 2

def apart (p : I → ℝ) (i : I) : ℝ := p i * (1-p i) / (1-collision p)
def same (p : I → ℝ) (i : I) : ℝ := p i ^ 2 / collision p

theorem zero_absorbing (p : I → ℝ) (i : I) (h : p i = 0) :
    apart p i = 0 ∧ same p i = 0 := by simp [apart,same,h]

variable [Nontrivial I]
variable {p : I → ℝ}

omit [Nontrivial I] in
theorem pair_bound (hp : Law p) (i j : I) (hij : i ≠ j) :
    p i + p j ≤ 1 := by
  classical
  have h : ∑ k ∈ ({i,j} : Finset I), p k ≤ ∑ k, p k :=
    sum_le_sum_of_subset_of_nonneg (subset_univ _) (fun k _ _ => (hp.1 k).le)
  simpa [hij,hp.2] using h

theorem below (hp : Law p) (i : I) : p i < 1 := by
  obtain ⟨j,hj⟩ := exists_ne i
  linarith [pair_bound hp i j hj.symm, hp.1 j]

theorem masses (hp : Law p) : 0 < collision p ∧ collision p < 1 := by
  constructor
  · exact sum_pos (fun i _ => pow_pos (hp.1 i) _) univ_nonempty
  · calc
      collision p < ∑ i, p i := sum_lt_sum_of_nonempty univ_nonempty fun i _ => by
        nlinarith [mul_pos (hp.1 i) (sub_pos.mpr (below hp i))]
      _ = 1 := hp.2

theorem mixture (hp : Law p) (i : I) :
    (1-collision p)*apart p i + collision p*same p i = p i := by
  have c := (masses hp).1.ne'
  have d := (sub_pos.mpr (masses hp).2).ne'
  unfold apart same
  field_simp
  ring

theorem branches (hp : Law p) : Law (apart p) ∧ Law (same p) := by
  have c := (masses hp).1
  have d := sub_pos.mpr (masses hp).2
  refine ⟨⟨fun i => div_pos (mul_pos (hp.1 i) (sub_pos.mpr (below hp i))) d, ?_⟩,
    ⟨fun i => div_pos (pow_pos (hp.1 i) _) c, ?_⟩⟩
  · unfold apart
    simp_rw [div_eq_mul_inv]
    rw [← sum_mul, ← div_eq_mul_inv]
    simp_rw [mul_sub,mul_one,← sq]
    rw [sum_sub_distrib,hp.2]
    exact div_self d.ne'
  · unfold same
    simp_rw [div_eq_mul_inv]
    rw [← sum_mul, ← div_eq_mul_inv]
    exact div_self c.ne'

theorem same_ratio (hp : Law p) (i j : I) (n : ℕ) :
    (same^[n] p) i / (same^[n] p) j = (p i / p j) ^ (2 ^ n) := by
  induction n generalizing p with
  | zero => simp
  | succ n ih =>
    rw [Function.iterate_succ_apply, ih (branches hp).2]
    unfold same
    rw [div_div_div_cancel_right₀ (masses hp).1.ne', ← div_pow, ← pow_mul,
        pow_succ']

omit [Nontrivial I] in
theorem difference (p : I → ℝ) (i j : I) :
    apart p i - apart p j = (p i - p j)*(1-p i-p j)/(1-collision p) := by
  unfold apart
  rw [← sub_div]
  ring

theorem ordered (hp : Law p) (i j : I) (h : p i ≤ p j) :
    apart p i ≤ apart p j := by
  by_cases eq : i = j
  · exact eq ▸ le_refl _
  apply sub_nonneg.mp
  rw [difference]
  exact div_nonneg (mul_nonneg (sub_nonneg.mpr h)
    (by linarith [pair_bound hp i j eq])) (sub_nonneg.mpr (masses hp).2.le)

def Bracket (p : I → ℝ) (a b : I) : Prop := ∀ i, p a ≤ p i ∧ p i ≤ p b

def spread (p : I → ℝ) (a b : I) : ℝ := p b / p a - 1

def rate (I : Type*) [Fintype I] : ℝ := 1-1/((Fintype.card I : ℝ)-1)

theorem cardinal : 1 < (Fintype.card I : ℝ) := by
  exact_mod_cast Fintype.one_lt_card

theorem decay : 0 ≤ rate I ∧ rate I < 1 := by
  have h : 2 ≤ (Fintype.card I : ℝ) := by
    exact_mod_cast Nat.succ_le_of_lt (Fintype.one_lt_card (α:=I))
  have d : 0 < (Fintype.card I : ℝ)-1 := by linarith
  unfold rate
  exact ⟨sub_nonneg.mpr ((div_le_iff₀ d).mpr (by linarith)),
    sub_lt_self _ (one_div_pos.mpr d)⟩

theorem spread_exact (hp : Law p) (a b : I) :
    spread (apart p) a b = (1 - p b / (1-p a)) * spread p a b := by
  have h := (sub_pos.mpr (masses hp).2).ne'
  have k := (sub_pos.mpr (below hp a)).ne'
  have u := (hp.1 a).ne'
  unfold spread apart
  field_simp
  ring

variable {a b : I}

theorem next_bracket (hp : Law p) (h : Bracket p a b) : Bracket (apart p) a b :=
  fun i => ⟨ordered hp a i (h i).1, ordered hp i b (h i).2⟩

theorem contraction (hp : Law p) (h : Bracket p a b) :
    spread (apart p) a b ≤ rate I * spread p a b := by
  classical
  have pos : 0 < (Fintype.card I : ℝ)-1 := sub_pos.mpr cardinal
  have bound : 1 - p a ≤ ((Fintype.card I : ℝ)-1)*p b := by
    have e := univ.sum_erase_add p (mem_univ a)
    have k : (∑ i ∈ univ.erase a, p i) ≤ ∑ _i ∈ univ.erase a, p b :=
      sum_le_sum fun i _ => (h i).2
    rw [sum_const,nsmul_eq_mul,card_erase_of_mem (mem_univ a),card_univ,
      Nat.cast_sub Fintype.card_pos, Nat.cast_one] at k
    linarith [hp.2]
  rw [spread_exact hp]
  apply mul_le_mul_of_nonneg_right
  · unfold rate
    apply sub_le_sub_left
    exact (div_le_div_iff₀ pos (sub_pos.mpr (below hp a))).mpr (by linarith)
  · exact sub_nonneg.mpr ((one_le_div (hp.1 a)).mpr (h b).1)

theorem geometric (hp : Law p) (h : Bracket p a b) (n : ℕ) :
    Law (apart^[n] p) ∧ Bracket (apart^[n] p) a b ∧
    spread (apart^[n] p) a b ≤ rate I ^ n * spread p a b := by
  induction n with
  | zero => simpa using And.intro hp (And.intro h (le_refl (spread p a b)))
  | succ n ih =>
    rw [Function.iterate_succ_apply', pow_succ', mul_assoc]
    exact ⟨(branches ih.1).1, next_bracket ih.1 ih.2.1, (contraction ih.1 ih.2.1).trans
      (mul_le_mul_of_nonneg_left ih.2.2 decay.1)⟩

theorem sharp (hp : Law p) (flat : ∀ i, i ≠ a → p i = p b) (n : ℕ) :
    spread (apart^[n] p) a b = rate I ^ n * spread p a b := by
  classical
  induction n generalizing p with
  | zero => simp
  | succ n ih =>
    have step : ∀ i, i ≠ a → apart p i = apart p b := by
      intro i hi
      simp only [apart,flat i hi]
    have count : 1 - p a = ((Fintype.card I : ℝ)-1)*p b := by
      have e := univ.sum_erase_add p (mem_univ a)
      have k : (∑ i ∈ univ.erase a, p i) = ∑ _i ∈ univ.erase a, p b :=
        sum_congr rfl fun i hi => flat i (mem_erase.mp hi).1
      rw [sum_const,nsmul_eq_mul,card_erase_of_mem (mem_univ a),card_univ,
        Nat.cast_sub Fintype.card_pos, Nat.cast_one] at k
      linarith [hp.2]
    have pos : 0 < (Fintype.card I : ℝ)-1 := sub_pos.mpr cardinal
    have eq : p b / (1 - p a) = 1 / ((Fintype.card I : ℝ)-1) :=
      (div_eq_div_iff (sub_pos.mpr (below hp a)).ne' pos.ne').mpr (by linarith)
    rw [Function.iterate_succ_apply, ih (branches hp).1 step, spread_exact hp, eq,
      pow_succ,mul_assoc]
    rfl

theorem bracket_center (hp : Law p) (h : Bracket p a b) :
    p a ≤ 1 / (Fintype.card I : ℝ) ∧ 1 / (Fintype.card I : ℝ) ≤ p b := by
  have pos : 0 < (Fintype.card I : ℝ) := lt_trans zero_lt_one cardinal
  have l : (∑ _i : I, p a) ≤ ∑ i, p i := sum_le_sum fun i _ => (h i).1
  have r : (∑ i, p i) ≤ (∑ _i : I, p b) := sum_le_sum fun i _ => (h i).2
  simp only [sum_const,card_univ,nsmul_eq_mul,hp.2] at l r
  exact ⟨(le_div_iff₀ pos).mpr (by linarith), (div_le_iff₀ pos).mpr (by linarith)⟩

theorem error (hp : Law p) (h : Bracket p a b) (i : I) :
    |p i - 1 / (Fintype.card I : ℝ)| ≤ spread p a b := by
  have e := bracket_center hp h
  have le : p b - p a ≤ spread p a b := by
    unfold spread
    rw [le_sub_iff_add_le, le_div_iff₀ (hp.1 a)]
    nlinarith [mul_nonneg (sub_nonneg.mpr (h b).1) (sub_nonneg.mpr (below hp a).le)]
  exact (abs_le.mpr ⟨by linarith [(h i).1,e.2], by linarith [(h i).2,e.1]⟩ :
    |p i - 1 / (Fintype.card I : ℝ)| ≤ p b - p a).trans le

theorem converges (hp : Law p) (i : I) :
    Tendsto (fun n : ℕ => (apart^[n] p) i) atTop (𝓝 (1 / (Fintype.card I : ℝ))) := by
  obtain ⟨a,_,ha⟩ := exists_min_image univ p univ_nonempty
  obtain ⟨b,_,hb⟩ := exists_max_image univ p univ_nonempty
  have bounds : Bracket p a b := fun j => ⟨ha j (mem_univ j),hb j (mem_univ j)⟩
  apply tendsto_iff_dist_tendsto_zero.mpr
  have z : Tendsto (fun n : ℕ => rate I ^ n * spread p a b) atTop (𝓝 0) := by
    simpa using (tendsto_pow_atTop_nhds_zero_of_lt_one
      (decay (I:=I)).1 decay.2).mul_const (spread p a b)
  exact squeeze_zero (fun _ => dist_nonneg) (fun n => by
    rw [Real.dist_eq]
    obtain ⟨law,span,cap⟩ := geometric hp bounds n
    exact (error law span i).trans cap) z

theorem fixed_equivalence (hp : Law p) :
    apart p = p ↔ same p = p := by
  have c := (masses hp).1.ne'
  have d := (sub_pos.mpr (masses hp).2).ne'
  constructor
  · intro h
    funext i
    apply mul_left_cancel₀ c
    have e := mixture hp i
    rw [h] at e
    linarith
  · intro h
    funext i
    apply mul_left_cancel₀ d
    have e := mixture hp i
    rw [h] at e
    linarith

theorem stationary (hp : Law p) :
    same p = p ↔ ∀ i j, p i = p j := by
  constructor
  · intro h
    have equal : ∀ i, p i = collision p := by
      intro i
      have e : p i ^ 2 / collision p = p i := congrFun h i
      rw [div_eq_iff (masses hp).1.ne', sq] at e
      exact mul_left_cancel₀ (hp.1 i).ne' e
    exact fun i j => (equal i).trans (equal j).symm
  · intro h
    funext i
    have e : collision p = p i := by
      unfold collision
      calc
        _ = ∑ j, p j * p i := sum_congr rfl fun j _ => by rw [sq,h j i]
        _ = p i := by rw [← sum_mul,hp.2,one_mul]
    unfold same
    rw [e,sq,mul_div_cancel_right₀ _ (hp.1 i).ne']

#print axioms zero_absorbing
#print axioms pair_bound
#print axioms below
#print axioms masses
#print axioms mixture
#print axioms branches
#print axioms same_ratio
#print axioms difference
#print axioms ordered
#print axioms cardinal
#print axioms decay
#print axioms spread_exact
#print axioms next_bracket
#print axioms contraction
#print axioms geometric
#print axioms sharp
#print axioms bracket_center
#print axioms error
#print axioms converges
#print axioms fixed_equivalence
#print axioms stationary
end Drift
