import Mathlib.Algebra.BigOperators.Ring
import Mathlib.Algebra.BigOperators.Fin
import Mathlib.Data.Real.Basic
import Mathlib.Data.ZMod.Basic
import Mathlib.Tactic
/-! # Does the mix remember its start?

Agent-written, Dec 30, 2026 (Maldacena session). Lean 4.15.0, Mathlib. Step 142. With none favoured all kinds end up equally common (steps 132 and 140).
Near even, a leaning f of the kinds is pulled by the others of each kind. If each kind is other to d kinds, and the sum of f over the others of m is
r f(m) for every m, then the leaning grows like (number of acts)^(2r/d), while chance grows like the square root of the number of acts. So the exponent
2r/d says whether the start is forgotten (below 1/2), is just lost (1/2), or is remembered for ever (above 1/2). Here: the exponents, exactly.
1. `near_even`: how many pairs make each kind, when the numbers are c + f(m): c² d + 2 c (sum of f over the others of m) + a part of second order.
2. `complete`: in a complete frame (no charged meaning is silent to all) with M meanings, (2r/d)² = 4/M. With p pairs, M = 4^p, and the exponent is at
   most 2^(1-p). `border`: it is 1/2 in size exactly when M = 16: two pairs.
3. `row`: kinds that are the pairs of N points (what a row of N - 1 start items makes). A leaning a(i) + a(j) has r = N - 4, and d = 2 (N - 2)
   (`row_others`). `row_rest`: every leaning with sum 0 at each point has r = -2. `row_border`: the exponent (N - 4)/(N - 2) is 1/2 exactly at N = 6. -/
open Finset
set_option linter.unusedSectionVars false
namespace Memory
variable {M : Type*} [AddCommGroup M] [Fintype M] [DecidableEq M]
/-- a comparison: symmetric, silent to itself, additive, and twice a meaning is nothing -/
structure Frame (M : Type*) [AddCommGroup M] where
  B : M → M → ZMod 2
  add : ∀ a m n, B a (m + n) = B a m + B a n
  self : ∀ a, B a a = 0
  symm : ∀ a b, B a b = B b a
  two : ∀ m : M, m + m = 0
variable (F : Frame M)
def Q (x : M → ℝ) (m : M) : ℝ := ∑ n, if F.B m n = 1 then x n * x (m + n) else 0
variable {F}
theorem bit : ∀ a : ZMod 2, a = 0 ∨ a = 1 := by decide
theorem back (F : Frame M) (m n : M) : m + (m + n) = n := by rw [← add_assoc, F.two, zero_add]
theorem flip (F : Frame M) (f : M → ℝ) (m : M) : ∑ n, f n = ∑ n, f (m + n) :=
  (Function.Involutive.bijective (f := fun n => m + n) (fun n => back F m n)).sum_comp f |>.symm
/-- **Near even.** K holds the kinds; it is shut. -/
theorem near_even {K : Finset M} (shut : ∀ a ∈ K, ∀ b ∈ K, F.B a b = 1 → a + b ∈ K) (c : ℝ) {f : M → ℝ} (off : ∀ m, m ∉ K → f m = 0) {m : M} (hm : m ∈ K) :
    Q F (fun n => if n ∈ K then c + f n else 0) m = c ^ 2 * (K.filter fun n => F.B m n = 1).card + 2 * c * (∑ n ∈ K, if F.B m n = 1 then f n else 0) + Q F f m := by
  have mem : ∀ n, F.B m n = 1 → (m + n ∈ K ↔ n ∈ K) := fun n h => ⟨fun k => by
    have := shut m hm (m + n) k (by rw [F.add, F.self, zero_add]; exact h); rwa [back F] at this, fun k => shut m hm n k h⟩
  have e1 : Q F (fun n => if n ∈ K then c + f n else 0) m = ∑ n, ((if F.B m n = 1 ∧ n ∈ K then c ^ 2 else 0) + c * (if F.B m n = 1 then f n else 0) + c * (if F.B m n = 1 then f (m + n) else 0) + if F.B m n = 1 then f n * f (m + n) else 0) := by
    unfold Q; refine sum_congr rfl fun n _ => ?_
    by_cases h : F.B m n = 1
    · by_cases k : n ∈ K
      · have k2 := (mem n h).2 k; simp only [h, k, k2, if_true, and_self]; ring
      · have k2 : m + n ∉ K := fun q => k ((mem n h).1 q); simp [h, k, k2, off n k, off (m + n) k2]
    · simp [h]
  have e2 : ∑ n, (if F.B m n = 1 then f (m + n) else 0) = ∑ n, if F.B m n = 1 then f n else 0 := by
    rw [flip F (fun n => if F.B m n = 1 then f n else 0) m]; refine sum_congr rfl fun n _ => ?_; rw [F.add, F.self, zero_add]
  have e3 : ∑ n, (if F.B m n = 1 then f n else 0) = ∑ n ∈ K, if F.B m n = 1 then f n else 0 :=
    (sum_subset (subset_univ K) fun n _ k => by rw [off n k, ite_self]).symm
  have e4 : ∑ n, (if F.B m n = 1 ∧ n ∈ K then c ^ 2 else 0) = c ^ 2 * (K.filter fun n => F.B m n = 1).card := by
    rw [← sum_filter, sum_const, nsmul_eq_mul, mul_comm]; congr 3; ext n; simp [and_comm]
  rw [e1, sum_add_distrib, sum_add_distrib, sum_add_distrib, ← mul_sum, ← mul_sum, e2, e3, e4]; unfold Q; ring
/-! ## Complete frames -/
/-- the sum of f over the others of m -/
def pull (F : Frame M) (f : M → ℝ) (m : M) : ℝ := ∑ n, if F.B m n = 1 then f n else 0
theorem half (full : ∀ m, m ≠ 0 → ∃ a, F.B m a = 1) {m : M} (hm : m ≠ 0) : 2 * ∑ n, (if F.B m n = 1 then (1 : ℝ) else 0) = Fintype.card M := by
  obtain ⟨a, ha⟩ := full m hm
  rw [two_mul]; nth_rewrite 1 [flip F _ a]; rw [← sum_add_distrib]
  have : ∀ n, ((if F.B m (a + n) = 1 then (1 : ℝ) else 0) + if F.B m n = 1 then 1 else 0) = 1 := fun n => by
    rw [F.add, ha]; rcases bit (F.B m n) with h | h <;> rw [h] <;> simp
  simp [this]
theorem quarter (full : ∀ m, m ≠ 0 → ∃ a, F.B m a = 1) {m p : M} (hm : m ≠ 0) (hp : p ≠ 0) (mp : m ≠ p) : 4 * ∑ n, (if F.B m n = 1 ∧ F.B p n = 1 then (1 : ℝ) else 0) = Fintype.card M := by
  have s0 : m + p ≠ 0 := fun h => mp (by have := congrArg (· + p) h; simpa [add_assoc, F.two] using this)
  have a := half full hm; have b := half full hp; have c := half full s0
  have e : 2 * ∑ n, (if F.B m n = 1 ∧ F.B p n = 1 then (1 : ℝ) else 0) = ∑ n, (if F.B m n = 1 then (1 : ℝ) else 0) + ∑ n, (if F.B p n = 1 then (1 : ℝ) else 0) - ∑ n, if F.B (m + p) n = 1 then (1 : ℝ) else 0 := by
    rw [mul_sum, ← sum_add_distrib, ← sum_sub_distrib]; refine sum_congr rfl fun n _ => ?_
    rw [F.symm (m + p) n, F.add, F.symm n m, F.symm n p]
    rcases bit (F.B m n) with h | h <;> rcases bit (F.B p n) with k | k <;> rw [h, k] <;> norm_num
    rw [if_neg (by decide)]; norm_num
  linarith
/-- **Complete frames.** If the others of each kind pull a leaning f (with sum 0) by a factor r, then 4 r² = the number of meanings. -/
theorem complete (full : ∀ m, m ≠ 0 → ∃ a, F.B m a = 1) {f : M → ℝ} (f0 : f 0 = 0) (s0 : ∑ m, f m = 0) {r : ℝ} (h : ∀ m, m ≠ 0 → pull F f m = r * f m) (ne : ∃ m, f m ≠ 0) : 4 * r ^ 2 = Fintype.card M := by
  obtain ⟨m, hm⟩ := ne
  have m0 : m ≠ 0 := by rintro rfl; exact hm f0
  have p0 : pull F f 0 = 0 := sum_eq_zero fun n _ => by
    have : F.B 0 n = 0 := by have := F.add n 0 0; rw [add_zero] at this; rw [F.symm]; simpa using this
    rw [this]; simp
  have h' : ∀ m, pull F f m = r * f m := fun m => by by_cases k : m = 0; · rw [k, p0, f0, mul_zero]
                                                     · exact h m k
  have twice : pull F (pull F f) m = r ^ 2 * f m := by
    have : pull F (pull F f) m = ∑ n, if F.B m n = 1 then r * f n else 0 := sum_congr rfl fun n _ => by rw [h']
    rw [this]; have q := h' m; unfold pull at q; rw [sq, mul_assoc, ← q, mul_sum]; exact sum_congr rfl fun n _ => by split_ifs <;> ring
  have count : pull F (pull F f) m = ∑ p, f p * ∑ n, if F.B m n = 1 ∧ F.B p n = 1 then (1 : ℝ) else 0 := by
    unfold pull; simp only [mul_sum]; rw [sum_comm]; refine sum_congr rfl fun n _ => ?_
    split_ifs with k
    · refine sum_congr rfl fun p _ => ?_; rw [F.symm n p]; simp only [k, true_and]; split_ifs <;> ring
    · simp [k]
  have each : ∀ p, 4 * (f p * ∑ n, if F.B m n = 1 ∧ F.B p n = 1 then (1 : ℝ) else 0) = Fintype.card M * f p + if p = m then Fintype.card M * f m else 0 := by
    intro p
    by_cases k : p = m
    · subst k; have := half full m0; simp only [and_self, if_true]
      rw [← this]; ring
    · by_cases z : p = 0
      · subst z; simp [f0, k]
      · have := quarter full m0 z (Ne.symm k); rw [if_neg k, add_zero, ← this]; ring
  have : 4 * (r ^ 2 * f m) = Fintype.card M * f m := by
    rw [← twice, count, mul_sum, sum_congr rfl fun p _ => each p, sum_add_distrib, ← mul_sum, s0, mul_zero, zero_add, sum_ite_eq' univ m, if_pos (mem_univ m)]
  have := mul_right_cancel₀ hm (by linarith : 4 * r ^ 2 * f m = Fintype.card M * f m); exact this
/-- **Two pairs stand on the border.** In a complete frame each kind is other to d = M/2 kinds, and the exponent 2r/d has size 1/2 exactly when M = 16. -/
theorem border {r d c : ℝ} (c0 : 0 < c) (h : 4 * r ^ 2 = c) (hd : 2 * d = c) : (2 * r / d) ^ 2 = 4 / c ∧ ((2 * r / d) ^ 2 = (1 / 2) ^ 2 ↔ c = 16) := by
  have d0 : d ≠ 0 := by rintro rfl; linarith
  have e : (2 * r / d) ^ 2 = 4 / c := by rw [div_pow, div_eq_div_iff (by positivity) c0.ne']; nlinarith
  refine ⟨e, ?_⟩; rw [e, div_eq_iff c0.ne']; constructor <;> intro k <;> linarith
/-! ## Rows: the pairs of N points -/
/-- the sum of f over the others of the pair {i, j}: all pairs that share one point with it -/
def pullRow {N : ℕ} (f : Fin N → Fin N → ℝ) (i j : Fin N) : ℝ := ∑ k ∈ (univ.erase i).erase j, (f i k + f j k)
theorem skip {N : ℕ} {i j : Fin N} (h : i ≠ j) (g : Fin N → ℝ) : ∑ k ∈ (univ.erase i).erase j, g k = ∑ k, g k - g i - g j := by
  have a := add_sum_erase univ g (mem_univ i); have b := add_sum_erase (univ.erase i) g (mem_erase.2 ⟨h.symm, mem_univ j⟩); linarith
theorem row_others {N : ℕ} {i j : Fin N} (h : i ≠ j) : pullRow (fun _ _ => 1) i j = 2 * (N - 2) := by unfold pullRow; rw [skip h]; simp; ring
theorem row {N : ℕ} {a : Fin N → ℝ} (s : ∑ i, a i = 0) {i j : Fin N} (h : i ≠ j) : pullRow (fun i j => a i + a j) i j = (N - 4) * (a i + a j) := by
  unfold pullRow; rw [skip h]; simp only [sum_add_distrib, sum_const, card_univ, Fintype.card_fin, nsmul_eq_mul, s]; ring
theorem row_rest {N : ℕ} {f : Fin N → Fin N → ℝ} (sy : ∀ i j, f i j = f j i) (d : ∀ i, f i i = 0) (s : ∀ i, ∑ j, f i j = 0) {i j : Fin N} (h : i ≠ j) : pullRow f i j = -2 * f i j := by
  unfold pullRow; rw [skip h, sum_add_distrib, s, s, d, d, sy j i]; ring
theorem row_border {N : ℝ} (h : 2 < N) : 2 * (N - 4) / (2 * (N - 2)) = (N - 4) / (N - 2) ∧ ((N - 4) / (N - 2) = 1 / 2 ↔ N = 6) ∧ (1 / 2 < (N - 4) / (N - 2) ↔ 6 < N) := by
  have p : 0 < N - 2 := by linarith
  refine ⟨mul_div_mul_left _ _ two_ne_zero, ?_, ?_⟩
  · rw [div_eq_div_iff p.ne' two_ne_zero]; constructor <;> intro k <;> linarith
  · rw [div_lt_div_iff₀ two_pos p]; constructor <;> intro k <;> linarith
end Memory
#print axioms Memory.near_even
#print axioms Memory.complete
#print axioms Memory.border
#print axioms Memory.row
#print axioms Memory.row_others
#print axioms Memory.row_rest
#print axioms Memory.row_border
