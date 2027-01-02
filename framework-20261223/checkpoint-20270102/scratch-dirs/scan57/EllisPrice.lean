import Mathlib
/-! # What is the least that must be added? Lean 4.15.0, Mathlib v4.15.0. Agent-written, Dec 30, 2026.
The list of runs 41 to 49 is made shorter where one line follows from the others. -/
open Finset
namespace Price
/-! ## Off the list: what each new value is made of -/
/-- The part of the store that sees the value v at one act: the links to the neighbours N at the same tick (values V), the tick before (b) and the tick after (a). Ticks count with the opposite sign, with the weight s. -/
def part {P : Type*} (N : Finset P) (V : P → ℝ) (s a b v : ℝ) : ℝ := (∑ q ∈ N, (V q - v) ^ 2) - s * ((a - v) ^ 2 + (v - b) ^ 2)
theorem part_moves {P : Type*} (N : Finset P) (V : P → ℝ) (s a b v d : ℝ) :
    part N V s a b (v + d) - part N V s a b (v - d) = 4 * d * (s * (a + b - 2 * v) - (∑ q ∈ N, V q - N.card * v)) := by
  have h : (∑ q ∈ N, (V q - (v + d)) ^ 2) - ∑ q ∈ N, (V q - (v - d)) ^ 2 = -(4 * d) * (∑ q ∈ N, V q - N.card * v) := by
    rw [← sum_sub_distrib, sum_congr rfl (fun q _ => show (V q - (v + d)) ^ 2 - (V q - (v - d)) ^ 2 = -(4 * d) * (V q - v) by ring), ← mul_sum, sum_sub_distrib, sum_const, nsmul_eq_mul]
  unfold part; linear_combination h
/-- **1.** If a small change of v costs nothing, the next value is fixed by what is already there: the neighbours, the value itself and the one before. So it is made of these, and must wait for them. -/
theorem made_of {P : Type*} (N : Finset P) (V : P → ℝ) (s a b v : ℝ) (hs : s ≠ 0) :
    (∀ d, part N V s a b (v + d) = part N V s a b (v - d)) ↔ a = 2 * v - b + (∑ q ∈ N, V q - N.card * v) / s := by
  constructor
  · intro h; have := part_moves N V s a b v 1; rw [h 1, sub_self] at this
    have e : s * (a + b - 2 * v) = ∑ q ∈ N, V q - N.card * v := by linarith
    rw [← e]; field_simp
  · intro h d; have := part_moves N V s a b v d
    have e : s * (a + b - 2 * v) - (∑ q ∈ N, V q - N.card * v) = 0 := by rw [h]; field_simp; ring
    rw [e, mul_zero] at this; linarith
/-- **2.** With s = half the number of the neighbours this is just the act of `News`: twice their mean, less the old value. -/
theorem act_of_news {P : Type*} (N : Finset P) (V : P → ℝ) (b v : ℝ) (h : (N.card : ℝ) ≠ 0) :
    2 * v - b + (∑ q ∈ N, V q - N.card * v) / (N.card / 2) = 2 * ((∑ q ∈ N, V q) / N.card) - b := by field_simp; ring
/-! ## Off the list: the strength -/
/-- **3.** x = the change of the store of the lengths, y = the change of the length of matter's line, k = the strength, M = the matter. Only M / k is in the rule. So the strength is the unit in which matter is counted. -/
theorem strength_is_unit (k M x y : ℝ) (hk : k ≠ 0) : k * x + M * y = 0 ↔ x + M / k * y = 0 := by
  constructor <;> intro h
  · field_simp; linarith
  · field_simp at h; linarith
/-! ## Off the list: that matter keeps its amount -/
/-- **4.** S = the store of small changes H of the lengths, B its part that is linear in each. D = the changes that nobody sees (all places moved). If S does not feel D, then matter T that obeys the rule does not feel D either. -/
theorem matter_unseen {X : Type*} [AddCommGroup X] (S : X → ℝ) (B : X → X → ℝ) (zero : S 0 = 0) (two : ∀ H u, S (H + u) = S H + B H u + S u) (T : X → ℝ) (H d : X)
    (unseen : ∀ G, S (G + d) = S G) (rule : ∀ u, B H u = T u) : T d = 0 := by
  have a := unseen 0; rw [zero_add, zero] at a
  have b := unseen H; rw [two, a] at b; rw [← rule d]; linarith
/-- For matter M at rest: the unseen change of the ticks is 2 K₀ ξ, where K₀ says how it goes from tick to tick. So the part of M that changes from tick to tick is nothing. -/
theorem amount_stays (M K₀ : ℝ) (h : ∀ ξ : ℝ, M * (2 * K₀ * ξ) = 0) : K₀ = 0 ∨ M = 0 := by
  have := h 1; rcases mul_eq_zero.1 this with a | a
  · exact .inr a
  · left; linarith
/-! ## Why nothing cheaper will do -/
/-- **5.** One number at each place, for all lengths and ticks there: then what light reaches is the same as without it. So light is neither bent nor late. -/
theorem one_number_no_bend (g x y z t : ℝ) (hg : g ≠ 0) : g * (x ^ 2 + y ^ 2 + z ^ 2 - t ^ 2) = 0 ↔ x ^ 2 + y ^ 2 + z ^ 2 = t ^ 2 := by
  rw [mul_eq_zero, or_iff_right hg, sub_eq_zero]
/-- **6.** The mean of the neighbours as a rule (news that smears) comes from no store: in a store each value answers to the other as the other to it. In that rule the value now answers to the one before, and not the other way round. -/
theorem smear_no_store (A : ℕ → ℕ → ℝ) (k : ℝ) (hk : k ≠ 0) (rule : ∀ t u, A t u = if u = t then 1 else if u + 1 = t then -k else 0) : ¬ ∀ t u, A t u = A u t := by
  intro s; have := s 1 0; rw [rule, rule] at this; norm_num at this; exact hk this
/-- **7.** With the sign of an edge the ticks have no news: every wave in space has values that grow without end or die. c = cos of the wave, below 1: then there is no steady w with cos w = 2 - c. -/
theorem plus_no_news (c : ℝ) (hc : c < 1) : ¬ ∃ w : ℝ, Real.cos w = 2 - c := by rintro ⟨w, h⟩; linarith [Real.cos_le_one w]
/-- **8.** If things do not go by the lengths, no clock shows them: a clock that makes one act for each tick, however long, reads the same with every lengths. -/
theorem no_clock_shows (acts : (ℕ → ℝ) → ℕ → ℝ) (blind : ∀ l n, acts l n = n) (l l' : ℕ → ℝ) : acts l = acts l' := by funext n; rw [blind, blind]
end Price
#print axioms Price.made_of
#print axioms Price.act_of_news
#print axioms Price.strength_is_unit
#print axioms Price.matter_unseen
#print axioms Price.amount_stays
#print axioms Price.one_number_no_bend
#print axioms Price.smear_no_store
#print axioms Price.plus_no_news
#print axioms Price.no_clock_shows
