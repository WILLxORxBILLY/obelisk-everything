import Mathlib.Algebra.BigOperators.Ring
import Mathlib.Data.Int.Interval
import Mathlib.Data.Real.Basic
import Mathlib.Data.Fintype.Card
import Mathlib.Tactic
/-! # Border or content. Lean 4.15.0, Mathlib. Agent-written, Dec 30, 2026. (CHAIN step 194)
How much of everything is other to a stretch of L places on a row (step 190): each thing has one end in it and one outside. W d is the weight of all things that lead d further on from a place; D holds all d
that occur (things at most n deep reach at most 2^n links, so there are finitely many).
1. `leaves`: from min (|d|, L) of the L places a step d leads out. 2. `lesser`: so C = sum of W d x min (|d|, L): a thing counts by its own length or by the stretch's, whichever is less.
3. `content`: if nothing is shorter than the stretch, C = L x all there is at a place. 4. `border`: if nothing is longer, C = sum of W d x |d|, the same for every such stretch.
5. `even`: on any net with finitely many places, if all pairs of places are joined alike, C is the number of places in the region times the number outside.
6. `tail`: C (L + 1) - C L is the weight of all things longer than L. -/
open Finset
namespace BorderOrContent
/-- the stretch of places 0, 1, .. , L - 1 -/
def S (L : ℕ) : Finset ℤ := Ico 0 (L : ℤ)
/-- **1.** -/
theorem leaves (L : ℕ) (d : ℤ) : ((S L).filter fun p => p + d ∉ S L).card = min d.natAbs L := by
  rcases le_total 0 d with h | h
  · have : (S L).filter (fun p => p + d ∉ S L) = Ico (max 0 ((L : ℤ) - d)) L := by
      ext p; simp only [S, mem_filter, mem_Ico, not_and, not_lt]; omega
    rw [this, Int.card_Ico]; omega
  · have : (S L).filter (fun p => p + d ∉ S L) = Ico 0 (min (L : ℤ) (-d)) := by
      ext p; simp only [S, mem_filter, mem_Ico, not_and, not_lt]; omega
    rw [this, Int.card_Ico]; omega
/-- all that is other to the stretch -/
def C (D : Finset ℤ) (W : ℤ → ℝ) (L : ℕ) : ℝ := ∑ d ∈ D, W d * (((S L).filter fun p => p + d ∉ S L).card : ℝ)
/-- **2.** -/
theorem lesser (D : Finset ℤ) (W : ℤ → ℝ) (L : ℕ) : C D W L = ∑ d ∈ D, W d * (min d.natAbs L : ℕ) := sum_congr rfl fun d _ => by rw [leaves]
/-- **6. The tail.** One place more adds the weight of all things longer than the stretch. -/
theorem tail (D : Finset ℤ) (W : ℤ → ℝ) (L : ℕ) : C D W (L + 1) - C D W L = ∑ d ∈ D.filter fun d => L < d.natAbs, W d := by
  rw [lesser, lesser, ← sum_sub_distrib, sum_filter]; refine sum_congr rfl fun d _ => ?_
  split_ifs with h
  · rw [min_eq_right (by omega), min_eq_right (by omega)]; push_cast; ring
  · rw [min_eq_left (by omega), min_eq_left (by omega)]; ring
/-- **3.** -/
theorem content (D : Finset ℤ) (W : ℤ → ℝ) (L : ℕ) (h : ∀ d ∈ D, L ≤ d.natAbs) : C D W L = L * ∑ d ∈ D, W d := by
  rw [lesser, mul_sum]; exact sum_congr rfl fun d hd => by rw [min_eq_right (h d hd), mul_comm]
/-- **4.** -/
theorem border (D : Finset ℤ) (W : ℤ → ℝ) (L : ℕ) (h : ∀ d ∈ D, d.natAbs ≤ L) : C D W L = ∑ d ∈ D, W d * d.natAbs := by
  rw [lesser]; exact sum_congr rfl fun d hd => by rw [min_eq_left (h d hd)]
/-- it is never more than either -/
theorem never_more (D : Finset ℤ) (W : ℤ → ℝ) (pos : ∀ d, 0 ≤ W d) (L : ℕ) : C D W L ≤ L * ∑ d ∈ D, W d ∧ C D W L ≤ ∑ d ∈ D, W d * d.natAbs := by
  rw [lesser, mul_sum]
  exact ⟨sum_le_sum fun d _ => by rw [mul_comm (L : ℝ)]; exact mul_le_mul_of_nonneg_left (by exact_mod_cast min_le_right _ _) (pos d),
    sum_le_sum fun d _ => mul_le_mul_of_nonneg_left (by exact_mod_cast min_le_left _ _) (pos d)⟩
/-- **5.** -/
theorem even {V : Type*} [Fintype V] [DecidableEq V] (c : ℝ) (A : Finset V) : ∑ _p ∈ A, ∑ _q ∈ Aᶜ, c = c * (A.card * (Aᶜ).card) := by
  simp only [sum_const, nsmul_eq_mul]; ring
end BorderOrContent
#print axioms BorderOrContent.leaves
#print axioms BorderOrContent.lesser
#print axioms BorderOrContent.content
#print axioms BorderOrContent.border
#print axioms BorderOrContent.never_more
#print axioms BorderOrContent.even
#print axioms BorderOrContent.tail
