import Mathlib.Algebra.Order.BigOperators.Group.Finset
import Mathlib.Data.Real.Basic
import Mathlib.Tactic
/-! # How far back must an order rule look? Lean 4.15.0, Mathlib. Agent-written, Jan 1, 2027. (CHAIN step 306)
The growing register in step. A rule puts the acts of a round in an order; acts it does not tell apart make a level, and inside a level any order may happen. K meanings; "within e" says: a share differs from 1/K by at most e.
1. `a_swing`        if a level holds d things of one meaning, d at least b times all that stands before it, and they come first, then the share of that meaning moves: it can not be within e of 1/K both before and after, unless e is large enough against b.
2. `few_kinds`      a round that at least doubles the whole, sorted into n levels: if at every moment, in every order inside the levels, all shares are within e, then 1 - 1/K - e is at most 2 e (2 n K + 1). So for given n, e can not be small; for small e, n must be large.
3. `both_inside`    if all but a part c of the things are of one sort, and all things together make at least s T² things, then all but a part 2c/s of what they make has both makers of that sort.
   `steps_down`     so if all but c of the things are new, then, looking down any fixed number of steps, all but a part (2/s)^k c of the things made later look alike: new, from new, from new. -/
open Finset
namespace LookBack
/-- **A swing** -/
theorem a_swing (T C d b e k : ℝ) (hT : 0 < T) (hb : 0 < b) (hd : b * T ≤ d) (before : |C / T - k| ≤ e) (after : |(C + d) / (T + d) - k| ≤ e) (ke : k + e ≤ 1) : b * (1 - k - e) ≤ 2 * e * (1 + b) := by
  have dp : 0 < d := lt_of_lt_of_le (mul_pos hb hT) hd
  have Td : 0 < T + d := by linarith
  have h1 := (abs_le.1 before).2; have h1' := (abs_le.1 before).1; have h2 := (abs_le.1 after).2
  have c1 : C ≤ (k + e) * T := by rw [← div_le_iff₀ hT]; linarith
  have c0 : (k - e) * T ≤ C := by rw [← le_div_iff₀ hT]; linarith
  have c2 : C + d ≤ (k + e) * (T + d) := by rw [← div_le_iff₀ Td]; linarith
  -- d (1 - k - e) is at most 2 e T
  have m : d * (1 - k - e) ≤ 2 * e * T := by nlinarith
  have g : 0 ≤ 1 - k - e := by linarith
  have m2 : b * T * (1 - k - e) ≤ 2 * e * T := (mul_le_mul_of_nonneg_right hd g).trans m
  have m3 : b * (1 - k - e) ≤ 2 * e := by
    have : (b * (1 - k - e)) * T ≤ (2 * e) * T := by linarith
    exact le_of_mul_le_mul_right this hT
  have e0 : 0 ≤ e := (abs_nonneg _).trans before
  nlinarith [mul_nonneg e0 hb.le]
theorem a_large_one {ι : Type*} (s : Finset ι) (ne : s.Nonempty) (f : ι → ℝ) : ∃ i ∈ s, ∑ j ∈ s, f j ≤ s.card * f i := by
  obtain ⟨i, hi, h⟩ := s.exists_max_image f ne
  exact ⟨i, hi, by rw [← nsmul_eq_mul]; exact Finset.sum_le_card_nsmul s f (f i) h⟩
/-- what stands before level c: the start C and the levels before it -/
def before {K n : ℕ} (C : Fin K → ℝ) (s : Fin n → Fin K → ℝ) (c : Fin n) (m : Fin K) : ℝ := C m + ∑ i ∈ univ.filter (· < c), s i m
/-- **Few kinds are not enough** -/
theorem few_kinds {K n : ℕ} (hK : 0 < K) (hn : 0 < n) (C : Fin K → ℝ) (s : Fin n → Fin K → ℝ) (s0 : ∀ i m, 0 ≤ s i m) (some : 0 < ∑ m, C m) (doubles : ∑ m, C m ≤ ∑ i, ∑ m, s i m) (e : ℝ) (ke : 1 / (K:ℝ) + e ≤ 1)
    (near : ∀ c m, |before C s c m / ∑ x, before C s c x - 1 / K| ≤ e ∧ |(before C s c m + s c m) / (∑ x, before C s c x + s c m) - 1 / K| ≤ e) :
    1 - 1 / (K:ℝ) - e ≤ 2 * e * (2 * n * K + 1) := by
  haveI : Nonempty (Fin n) := ⟨⟨0, hn⟩⟩; haveI : Nonempty (Fin K) := ⟨⟨0, hK⟩⟩
  have np : (0:ℝ) < n := by exact_mod_cast hn
  have kp : (0:ℝ) < K := by exact_mod_cast hK
  obtain ⟨c, _, hc⟩ := a_large_one (univ : Finset (Fin n)) univ_nonempty fun i => ∑ m, s i m
  obtain ⟨m, _, hm⟩ := a_large_one (univ : Finset (Fin K)) univ_nonempty fun m => s c m
  rw [Finset.card_univ, Fintype.card_fin] at hc hm
  set R := ∑ i, ∑ m, s i m with hR
  set T := ∑ x, before C s c x with hT
  have T1 : T = ∑ x, C x + ∑ i ∈ univ.filter (· < c), ∑ x, s i x := by rw [hT]; unfold before; rw [Finset.sum_add_distrib, Finset.sum_comm]
  have low : 0 ≤ ∑ i ∈ univ.filter (· < c), ∑ x, s i x := Finset.sum_nonneg fun i _ => Finset.sum_nonneg fun x _ => s0 i x
  have up : ∑ i ∈ univ.filter (· < c), ∑ x, s i x ≤ R := Finset.sum_le_sum_of_subset_of_nonneg (Finset.filter_subset _ _) fun i _ _ => Finset.sum_nonneg fun x _ => s0 i x
  have Tp : 0 < T := by rw [T1]; linarith
  have TR : T ≤ 2 * R := by rw [T1]; linarith
  have q : (0:ℝ) < 2 * n * K := by positivity
  have big : 1 / (2 * n * K) * T ≤ s c m := by
    rw [div_mul_eq_mul_div, one_mul, div_le_iff₀ q]
    have : R ≤ n * (K * s c m) := hc.trans (mul_le_mul_of_nonneg_left hm np.le)
    nlinarith
  have w := a_swing T (before C s c m) (s c m) (1 / (2 * n * K)) e (1 / K) Tp (by positivity) big (near c m).1 (near c m).2 ke
  have w2 := mul_le_mul_of_nonneg_left w q.le
  have l : 2 * n * K * (1 / (2 * n * K) * (1 - 1 / (K:ℝ) - e)) = 1 - 1 / (K:ℝ) - e := by rw [← mul_assoc, mul_one_div_cancel q.ne', one_mul]
  have r : 2 * n * K * (2 * e * (1 + 1 / (2 * n * K))) = 2 * e * (2 * n * K + 1) := by
    have : 2 * n * K * (1 / (2 * (n:ℝ) * K)) = 1 := mul_one_div_cancel q.ne'
    linear_combination 2 * e * this
  rwa [l, r] at w2
/-- **Both makers inside.** Of the ordered pairs from T things, those with a maker outside F are at most 2 |outside| T -/
theorem pairs_outside {α : Type*} [DecidableEq α] (A F : Finset α) : (((A ×ˢ A).filter fun p => ¬(p.1 ∈ F ∧ p.2 ∈ F)).card : ℝ) ≤ 2 * ((A \ F).card * A.card) := by
  have : ((A ×ˢ A).filter fun p => ¬(p.1 ∈ F ∧ p.2 ∈ F)) ⊆ (A \ F) ×ˢ A ∪ A ×ˢ (A \ F) := by
    intro p hp; rw [mem_filter, mem_product] at hp; rw [mem_union, mem_product, mem_product, mem_sdiff, mem_sdiff]
    by_cases a : p.1 ∈ F
    · exact Or.inr ⟨hp.1.1, hp.1.2, fun b => hp.2 ⟨a, b⟩⟩
    · exact Or.inl ⟨⟨hp.1.1, a⟩, hp.1.2⟩
  have c := (card_le_card this).trans (card_union_le _ _)
  rw [card_product, card_product] at c
  have c' : (((A ×ˢ A).filter fun p => ¬(p.1 ∈ F ∧ p.2 ∈ F)).card : ℝ) ≤ ((A \ F).card * A.card + A.card * (A \ F).card : ℕ) := by exact_mod_cast c
  refine c'.trans (le_of_eq ?_); push_cast; ring
theorem both_inside {α : Type*} [DecidableEq α] (A F : Finset α) (made : Finset (α × α)) (sub : made ⊆ A ×ˢ A) (s c : ℝ) (sp : 0 < s) (c0 : 0 ≤ c) (many : s * (A.card : ℝ) ^ 2 ≤ made.card) (few : ((A \ F).card : ℝ) ≤ c * A.card) :
    ((made.filter fun p => ¬(p.1 ∈ F ∧ p.2 ∈ F)).card : ℝ) ≤ 2 / s * c * made.card := by
  have a : ((made.filter fun p => ¬(p.1 ∈ F ∧ p.2 ∈ F)).card : ℝ) ≤ (((A ×ˢ A).filter fun p => ¬(p.1 ∈ F ∧ p.2 ∈ F)).card : ℝ) := by exact_mod_cast card_le_card (filter_subset_filter _ sub)
  have b := pairs_outside A F
  have Ap : (0:ℝ) ≤ A.card := Nat.cast_nonneg _
  have d : 2 * ((A \ F).card * (A.card:ℝ)) ≤ 2 * c * (A.card:ℝ) ^ 2 := by nlinarith
  have f : 2 * c * (A.card:ℝ) ^ 2 ≤ 2 / s * c * made.card := by
    have := mul_le_mul_of_nonneg_left many (show 0 ≤ 2 / s * c by positivity)
    have g : 2 / s * c * (s * (A.card : ℝ) ^ 2) = 2 * c * (A.card:ℝ) ^ 2 := by field_simp; ring
    linarith
  linarith
/-- **Steps down.** out k: the part of the things that does not look new all the way down k steps -/
theorem steps_down (s c : ℝ) (sp : 0 < s) (out : ℕ → ℝ) (zero : out 0 ≤ c) (step : ∀ k, out (k + 1) ≤ 2 / s * out k) : ∀ k, out k ≤ (2 / s) ^ k * c := by
  intro k; induction k with
  | zero => simpa using zero
  | succ k ih => exact (step k).trans (by rw [pow_succ, mul_comm ((2 / s) ^ k), mul_assoc]; exact mul_le_mul_of_nonneg_left ih (by positivity))
end LookBack
#print axioms LookBack.a_swing
#print axioms LookBack.few_kinds
#print axioms LookBack.both_inside
#print axioms LookBack.steps_down
