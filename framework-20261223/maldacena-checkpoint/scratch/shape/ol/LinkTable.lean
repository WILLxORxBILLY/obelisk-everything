import Mathlib.LinearAlgebra.Matrix.Trace
import Mathlib.LinearAlgebra.Matrix.Symmetric
import Mathlib.LinearAlgebra.Matrix.DotProduct
import Mathlib.Data.Real.Basic
import Mathlib.Tactic
/-! # Step 130's table on a net of places

Agent-written, Dec 30, 2026 (Maldacena session). Lean 4.15.0, Mathlib. For steps 130, 158 and 160.
On a net a thing is a link between two places. Two links are other when they share one place; i-k and k-j make i-j. P i j = the weight of all things that join i to j.
Step 130's table has 1 for a link with itself, -2 P(third link) for two others, 0 for two that are silent. `row` is that table applied to a function f on links.
f is written as a symmetric matrix with f i i = 0: no link joins a place to itself.
1. `row_eq`: with E = 1 - 4P, off the diagonal the row is that of (E f + f E)/2.
2. `form_eq`: so the form of the table is the trace of f E f. (Over ordered pairs; each link is counted twice.)
3. `at_least`: if x·Ex ≥ e x·x for all x, the form is at least e times that of f. So if E has no negative direction, the table has none.
4. `two_waves`: for f made of two functions u, v that share no place, the form is |v|² u·Eu + |u|² v·Ev. So where two such can be had with E nearly at its least,
   as far apart on an endless net, the least of the table is the least of E.
5. `three_places`: on three places it is not. With all P = 1/4 the table has no negative direction, and is flat, while E takes (1, 1, 1) to -(1, 1, 1). -/
open Finset Matrix
namespace LinkTable
variable {n : Type*} [Fintype n] [DecidableEq n]
/-- step 130's table on links, applied to f: the two sums run over the third place k -/
def row (P f : Matrix n n ℝ) (i j : n) : ℝ := f i j - 2 * ∑ k ∈ univ.filter (fun k => k ≠ i ∧ k ≠ j), (P j k * f i k + P i k * f k j)
/-- E = 1 - 4P -/
def E (P : Matrix n n ℝ) : Matrix n n ℝ := 1 - (4 : ℝ) • P
variable {P f : Matrix n n ℝ}
theorem row_eq (ps : P.IsSymm) (p0 : ∀ i, P i i = 0) (f0 : ∀ i, f i i = 0) (i j : n) : row P f i j = ((E P * f + f * E P) i j) / 2 := by
  have all : ∑ k ∈ univ.filter (fun k => k ≠ i ∧ k ≠ j), (P j k * f i k + P i k * f k j) = ∑ k, (P j k * f i k + P i k * f k j) := by
    refine sum_subset (filter_subset _ _) fun k _ h => ?_
    rw [mem_filter, not_and_or, not_and_or, not_not, not_not] at h
    rcases h with h | h | h
    · exact absurd (mem_univ _) h
    · rw [h, f0, p0]; ring
    · rw [h, f0, p0]; ring
  have e : (E P * f + f * E P) i j = 2 * f i j - 4 * ∑ k, (P j k * f i k + P i k * f k j) := by
    simp only [E, sub_mul, mul_sub, one_mul, mul_one, Matrix.smul_mul, Matrix.mul_smul, add_apply, sub_apply, smul_apply, smul_eq_mul, mul_apply, sum_add_distrib]
    have : ∑ k, f i k * P k j = ∑ k, P j k * f i k := sum_congr rfl fun k _ => by rw [← ps.apply k j]; ring
    rw [this]; ring
  unfold row; rw [all, e]; ring
theorem form_eq (ps : P.IsSymm) (p0 : ∀ i, P i i = 0) (fs : f.IsSymm) (f0 : ∀ i, f i i = 0) : ∑ i, ∑ j, f i j * row P f i j = trace (f * E P * f) := by
  have a : ∑ i, ∑ j, f i j * row P f i j = trace (f * (E P * f + f * E P)) / 2 := by
    rw [trace, sum_div]; refine sum_congr rfl fun i _ => ?_
    rw [diag_apply, mul_apply, sum_div]; refine sum_congr rfl fun j _ => ?_
    have g : (E P * f + f * E P) j i = (E P * f + f * E P) i j := by
      have es : (E P).IsSymm := by unfold E; exact (isSymm_one).sub (ps.smul 4)
      have : (E P * f + f * E P)ᵀ = E P * f + f * E P := by rw [transpose_add, transpose_mul, transpose_mul, fs.eq, es.eq, add_comm]
      exact congrFun (congrFun this i) j
    rw [row_eq ps p0 f0, g]; ring
  rw [a, mul_add, trace_add, ← mul_assoc, ← mul_assoc, trace_mul_comm (f * f) (E P), ← mul_assoc, trace_mul_comm (E P * f) f, ← mul_assoc]; ring
/-- the form is at least e times the size of f, both over ordered pairs -/
theorem at_least (fs : f.IsSymm) {e : ℝ} (h : ∀ x : n → ℝ, e * (x ⬝ᵥ x) ≤ x ⬝ᵥ (E P *ᵥ x)) : e * ∑ i, ∑ j, f i j ^ 2 ≤ trace (f * E P * f) := by
  have t : trace (f * E P * f) = ∑ i, (f i) ⬝ᵥ (E P *ᵥ f i) := by
    rw [trace]; refine sum_congr rfl fun i _ => ?_
    rw [diag_apply, mul_assoc, mul_apply]; refine sum_congr rfl fun j _ => ?_
    congr 1; rw [mul_apply]; exact sum_congr rfl fun k _ => by rw [fs.apply]
  rw [t, mul_sum]; refine sum_le_sum fun i _ => le_trans (le_of_eq ?_) (h (f i))
  congr 1; exact sum_congr rfl fun j _ => by ring
/-- two functions on places that share no place, as a function on links -/
def link (u v : n → ℝ) : Matrix n n ℝ := vecMulVec u v + vecMulVec v u
theorem two_waves (ps : P.IsSymm) (p0 : ∀ i, P i i = 0) {u v : n → ℝ} (apart : ∀ i, u i * v i = 0) : ∑ i, ∑ j, link u v i j * row P (link u v) i j = (v ⬝ᵥ v) * (u ⬝ᵥ (E P *ᵥ u)) + (u ⬝ᵥ u) * (v ⬝ᵥ (E P *ᵥ v)) := by
  have z : ∑ k, u k * v k = 0 := sum_eq_zero fun k _ => apart k
  have fs : (link u v).IsSymm := by unfold link Matrix.IsSymm; ext i j; simp only [transpose_apply, add_apply, vecMulVec_apply]; ring
  have f0 : ∀ i, link u v i i = 0 := fun i => by unfold link; simp only [add_apply, vecMulVec_apply]; linarith [apart i, mul_comm (v i) (u i)]
  have sq : ∀ i j, (link u v * link u v) i j = (v ⬝ᵥ v) * (u i * u j) + (u ⬝ᵥ u) * (v i * v j) := by
    intro i j
    have : ∀ k, link u v i k * link u v k j = u i * u j * (v k * v k) + v i * v j * (u k * u k) + (u i * v j + v i * u j) * (u k * v k) := fun k => by unfold link; simp only [add_apply, vecMulVec_apply]; ring
    rw [mul_apply, sum_congr rfl fun k _ => this k, sum_add_distrib, sum_add_distrib, ← mul_sum, ← mul_sum, ← mul_sum, z]; simp only [dotProduct]; ring
  rw [form_eq ps p0 fs f0, trace_mul_comm, ← mul_assoc, trace_mul_comm, trace]
  simp only [diag_apply, mul_apply (M := E P), sq, dotProduct, mulVec]
  rw [mul_sum, mul_sum, ← sum_add_distrib]; refine sum_congr rfl fun i _ => ?_
  rw [mul_sum, mul_sum, mul_sum, mul_sum, ← sum_add_distrib]; refine sum_congr rfl fun j _ => ?_; ring
/-- all three links of three places with the same weight 1/4 -/
noncomputable def quarter : Matrix (Fin 3) (Fin 3) ℝ := fun i j => if i = j then 0 else 1 / 4
theorem three_places : (∀ f : Matrix (Fin 3) (Fin 3) ℝ, f.IsSymm → (∀ i, f i i = 0) → 0 ≤ ∑ i, ∑ j, f i j * row quarter f i j) ∧ (∀ i j, i ≠ j → row quarter (fun i j => if i = j then 0 else 1) i j = 0) ∧
    E quarter *ᵥ (fun _ => 1) = fun _ => -1 := by
  have ps : quarter.IsSymm := by ext i j; simp only [transpose_apply, quarter, eq_comm]
  have p0 : ∀ i, quarter i i = 0 := fun i => if_pos rfl
  refine ⟨fun f fs f0 => ?_, fun i j h => ?_, ?_⟩
  · rw [form_eq ps p0 fs f0]
    have a := fs.apply 0 1; have b := fs.apply 0 2; have c := fs.apply 1 2
    simp only [trace, diag_apply, mul_apply, Fin.sum_univ_three, E, quarter, sub_apply, smul_apply, smul_eq_mul, one_apply, f0]
    norm_num [Fin.ext_iff]; rw [a, b, c]
    nlinarith [sq_nonneg (f 0 1 - f 0 2), sq_nonneg (f 0 1 - f 1 2), sq_nonneg (f 0 2 - f 1 2)]
  · rw [row_eq ps p0 (fun i => if_pos rfl)]
    fin_cases i <;> fin_cases j <;> first | exact absurd rfl h | (simp [E, quarter, mul_apply, Fin.sum_univ_three, one_apply, Fin.ext_iff]; try norm_num)
  · have q : ∀ i j : Fin 3, E quarter i j = if i = j then 1 else -1 := fun i j => by
      simp only [E, quarter, sub_apply, smul_apply, smul_eq_mul, one_apply]; split_ifs <;> norm_num
    funext i; simp only [mulVec, dotProduct, Fin.sum_univ_three, q]; fin_cases i <;> norm_num [Fin.ext_iff]
end LinkTable
#print axioms LinkTable.row_eq
#print axioms LinkTable.form_eq
#print axioms LinkTable.at_least
#print axioms LinkTable.two_waves
#print axioms LinkTable.three_places
