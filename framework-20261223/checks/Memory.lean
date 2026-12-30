import Mathlib.Algebra.BigOperators.Ring
import Mathlib.Algebra.BigOperators.Fin
import Mathlib.Data.Real.Basic
import Mathlib.Data.ZMod.Basic
import Mathlib.Tactic
/-! # Does the mix remember its start?

Agent-written, Dec 30, 2026 (Maldacena session). Lean 4.15.0, Mathlib. Step 144. With none favoured all kinds end up equally common (steps 132 and 140).
Near even, a leaning f of the kinds is pulled by the others of each kind. If each kind is other to d kinds, and the sum of f over the others of m is
r f(m) for every m, then the leaning grows like (number of acts)^(2r/d), while chance grows like the square root of the number of acts. So the exponent
2r/d says whether the start is forgotten (below 1/2), is just lost (1/2), or is remembered for ever (above 1/2). Here: the exponents, exactly.
1. `near_even`: how many pairs make each kind, when the numbers are c + f(m): c² d + 2 c (sum of f over the others of m) + a part of second order.
2. `complete`: in a complete frame (no charged meaning is silent to all) with M meanings, (2r/d)² = 4/M. With p pairs, M = 4^p, and the exponent is at
   most 2^(1-p). `border`: it is 1/2 in size exactly when M = 16: two pairs.
3. `row`: kinds that are the pairs of N points (what a row of N - 1 start items makes). A leaning a(i) + a(j) has r = N - 4, and d = 2 (N - 2)
   (`row_others`). `row_rest`: every leaning with sum 0 at each point has r = -2. `row_border`: the exponent (N - 4)/(N - 2) is 1/2 exactly at N = 6.
4. `charged`: let a complete frame have a charge q, q(m + n) = q(m) + q(n) + B(m, n), and let the kinds be the meanings with q = 1. Let t be the number
   of meanings with q = 0 less the number with q = 1. Then t² = M (`arf`), each kind is other to d = t (t - 2)/4 kinds (`charged_others`), and r is t/2 or
   - t/4. `charged_border`: so the exponent is 4/(t - 2) or - 2/(t - 2). For t = 8, 28 kinds, it is 2/3: these are the pairs of 8 points. For |t| ≥ 16
   it is at most 2/7 in size. So this sort never stands on the border.
By a known theorem (Shult 1974; Hall 1983 and 1989) rows, complete frames and the charged sort are all there is, up to copies of kinds. -/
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
/-! ## The charged sort -/
def χ (a : ZMod 2) : ℝ := if a = 0 then 1 else -1
theorem χ_add (a b : ZMod 2) : χ (a + b) = χ a * χ b := by
  rcases bit a with h | h <;> rcases bit b with k | k <;> rw [h, k] <;> simp [χ, show (1 : ZMod 2) + 1 = 0 from rfl]
theorem χ_sq (a : ZMod 2) : χ a * χ a = 1 := by rcases bit a with h | h <;> rw [h] <;> simp [χ]
theorem χ_one (a : ZMod 2) : (if a = 1 then (1 : ℝ) else 0) = (1 - χ a) / 2 := by rcases bit a with h | h <;> rw [h] <;> simp [χ]
theorem ite2 (P R : Prop) [Decidable P] [Decidable R] : (if P ∧ R then (1 : ℝ) else 0) = (if P then 1 else 0) * if R then 1 else 0 := by by_cases a : P <;> by_cases b : R <;> simp [a, b]
theorem ite3 (P R T : Prop) [Decidable P] [Decidable R] [Decidable T] : (if P ∧ R ∧ T then (1 : ℝ) else 0) = (if P then 1 else 0) * (if R then 1 else 0) * if T then 1 else 0 := by
  by_cases a : P <;> by_cases b : R <;> by_cases c : T <;> simp [a, b, c]
theorem sum_B (full : ∀ m, m ≠ 0 → ∃ a, F.B m a = 1) {m : M} (hm : m ≠ 0) : ∑ n, χ (F.B m n) = 0 := by
  obtain ⟨a, ha⟩ := full m hm
  have : ∑ n, χ (F.B m n) = - ∑ n, χ (F.B m n) := by
    nth_rewrite 1 [flip F _ a]; rw [← sum_neg_distrib]; refine sum_congr rfl fun n _ => ?_
    rw [F.add, χ_add, ha, show χ 1 = -1 by simp [χ]]; ring
  linarith
variable {q : M → ZMod 2}
/-- the meanings with charge 0, less those with charge 1 -/
def tilt (q : M → ZMod 2) : ℝ := ∑ n, χ (q n)
theorem shift (hq : ∀ m n, q (m + n) = q m + q n + F.B m n) (m : M) : ∑ n, χ (q n) * χ (F.B m n) = χ (q m) * tilt q := by
  unfold tilt; rw [mul_sum, flip F (fun n => χ (q m) * χ (q n)) m]; refine sum_congr rfl fun n _ => ?_
  rw [hq, χ_add, χ_add]; have := χ_sq (q m); calc _ = 1 * (χ (q n) * χ (F.B m n)) := by ring
    _ = _ := by rw [← this]; ring
theorem arf (full : ∀ m, m ≠ 0 → ∃ a, F.B m a = 1) (hq : ∀ m n, q (m + n) = q m + q n + F.B m n) : tilt q ^ 2 = Fintype.card M := by
  have q0 : q 0 = 0 := by have := hq 0 0; rw [add_zero, F.self, add_zero] at this; simpa using this
  have e : tilt q ^ 2 = ∑ m, χ (q m) * ∑ n, χ (F.B m n) := by
    have : ∀ m, χ (q m) * tilt q = ∑ n, χ (q n) * χ (F.B m n) := fun m => (shift hq m).symm
    calc tilt q ^ 2 = ∑ m, χ (q m) * tilt q := by rw [← sum_mul]; unfold tilt; ring
      _ = ∑ m, ∑ n, χ (q n) * χ (F.B m n) := sum_congr rfl fun m _ => this m
      _ = ∑ n, ∑ m, χ (q n) * χ (F.B m n) := sum_comm
      _ = _ := sum_congr rfl fun n _ => by rw [mul_sum]; exact sum_congr rfl fun m _ => by rw [F.symm]
  rw [e, sum_eq_single 0]
  · have b0 : ∀ n, F.B 0 n = 0 := fun n => by have := F.add n 0 0; rw [add_zero] at this; rw [F.symm]; simpa using this
    simp [q0, b0, χ]
  · intro m _ hm; rw [sum_B full hm, mul_zero]
  · intro h; exact absurd (mem_univ _) h
theorem charged_others (full : ∀ m, m ≠ 0 → ∃ a, F.B m a = 1) (hq : ∀ m n, q (m + n) = q m + q n + F.B m n) {m : M} (hm : q m = 1) :
    4 * ∑ n, (if F.B m n = 1 ∧ q n = 1 then (1 : ℝ) else 0) = Fintype.card M - 2 * tilt q := by
  have m0 : m ≠ 0 := by rintro rfl; have := hq 0 0; rw [add_zero, F.self, add_zero, hm] at this; exact absurd this (by decide)
  have e : ∀ n, (if F.B m n = 1 ∧ q n = 1 then (1 : ℝ) else 0) = (1 - χ (F.B m n) - χ (q n) + χ (q n) * χ (F.B m n)) / 4 := fun n => by
    have a := χ_one (F.B m n); have b := χ_one (q n)
    have : (if F.B m n = 1 ∧ q n = 1 then (1 : ℝ) else 0) = (if F.B m n = 1 then (1 : ℝ) else 0) * if q n = 1 then (1 : ℝ) else 0 := ite2 _ _
    rw [this, a, b]; ring
  simp only [e]; rw [← sum_div, sum_add_distrib, sum_sub_distrib, sum_sub_distrib, sum_B full m0, shift hq, hm]
  simp [χ, tilt]; ring
/-- **The charged sort.** r is t/2 or - t/4. -/
theorem charged (full : ∀ m, m ≠ 0 → ∃ a, F.B m a = 1) (hq : ∀ m n, q (m + n) = q m + q n + F.B m n) {f : M → ℝ} (off : ∀ m, q m ≠ 1 → f m = 0) (s0 : ∑ m, f m = 0) {r : ℝ}
    (h : ∀ m, q m = 1 → pull F f m = r * f m) (ne : ∃ m, f m ≠ 0) : r = tilt q / 2 ∨ r = - tilt q / 4 := by
  obtain ⟨m, hm⟩ := ne
  have qm : q m = 1 := by by_contra k; exact hm (off m k)
  set t := tilt q with ht
  have sq := arf full hq
  have m0 : m ≠ 0 := by rintro rfl; have := hq 0 0; rw [add_zero, F.self, add_zero, qm] at this; exact absurd this (by decide)
  -- how many kinds are other to both m and p
  let c : M → ℝ := fun p => ∑ n, if F.B m n = 1 ∧ F.B p n = 1 ∧ q n = 1 then (1 : ℝ) else 0
  have hc : ∀ p, q p = 1 → 8 * c p = Fintype.card M - 3 * t - χ (F.B m p) * t + if p = m then (Fintype.card M : ℝ) else 0 := by
    intro p qp
    have p0 : p ≠ 0 := by rintro rfl; have := hq 0 0; rw [add_zero, F.self, add_zero, qp] at this; exact absurd this (by decide)
    have e : ∀ n, (if F.B m n = 1 ∧ F.B p n = 1 ∧ q n = 1 then (1 : ℝ) else 0) = (1 - χ (q n) - χ (F.B m n) - χ (F.B p n) + χ (q n) * χ (F.B m n) + χ (q n) * χ (F.B p n) + χ (F.B (m + p) n) - χ (q n) * χ (F.B (m + p) n)) / 8 := fun n => by
      have a := χ_one (F.B m n); have b := χ_one (F.B p n); have d := χ_one (q n)
      have s : χ (F.B (m + p) n) = χ (F.B m n) * χ (F.B p n) := by rw [F.symm (m + p) n, F.add, χ_add, F.symm n m, F.symm n p]
      have : (if F.B m n = 1 ∧ F.B p n = 1 ∧ q n = 1 then (1 : ℝ) else 0) = (if F.B m n = 1 then (1 : ℝ) else 0) * (if F.B p n = 1 then (1 : ℝ) else 0) * if q n = 1 then (1 : ℝ) else 0 := ite3 _ _ _
      rw [this, a, b, d, s]; ring
    have last : ∑ n, χ (F.B (m + p) n) = if p = m then (Fintype.card M : ℝ) else 0 := by
      split_ifs with k
      · subst k; rw [F.two]
        have b0 : ∀ n, F.B 0 n = 0 := fun n => by have := F.add n 0 0; rw [add_zero] at this; rw [F.symm]; simpa using this
        simp [b0, χ]
      · exact sum_B full fun z => k (by have := congrArg (m + ·) z; simpa [back F] using this)
    show 8 * ∑ n, _ = _
    simp only [e]; rw [← sum_div, sum_sub_distrib, sum_add_distrib, sum_add_distrib, sum_add_distrib, sum_sub_distrib, sum_sub_distrib, sum_sub_distrib, sum_B full m0, sum_B full p0, shift hq, shift hq, shift hq, last, hq m p, qm, qp, χ_add, χ_add]
    have : ∑ n, χ (q n) = t := rfl
    rw [this, ← ht]; simp [χ]; ring
  have twice : ∑ n, (if F.B m n = 1 ∧ q n = 1 then pull F f n else 0) = r ^ 2 * f m := by
    have a : ∑ n, (if F.B m n = 1 ∧ q n = 1 then pull F f n else 0) = r * pull F f m := by
      unfold pull; rw [mul_sum]; refine sum_congr rfl fun n _ => ?_
      by_cases k : q n = 1
      · have := h n k; unfold pull at this; by_cases b : F.B m n = 1 <;> simp [k, b, this]
      · simp [k, off n k]
    rw [a, h m qm]; ring
  have count : ∑ n, (if F.B m n = 1 ∧ q n = 1 then pull F f n else 0) = ∑ p, f p * c p := by
    unfold pull; simp only [c, mul_sum]; rw [sum_comm]; refine sum_congr rfl fun n _ => ?_
    split_ifs with k
    · refine sum_congr rfl fun p _ => ?_; rw [F.symm n p]; simp only [k.1, k.2, true_and, and_true]; split_ifs <;> ring
    · refine (sum_eq_zero fun p _ => ?_).symm; rw [if_neg fun b => k ⟨b.1, b.2.2⟩, mul_zero]
  have pullχ : ∑ p, f p * χ (F.B m p) = -2 * (r * f m) := by
    rw [← h m qm]; unfold pull
    have : ∀ p, f p * χ (F.B m p) = f p - 2 * if F.B m p = 1 then f p else 0 := fun p => by rcases bit (F.B m p) with k | k <;> rw [k] <;> simp [χ]; ring
    simp only [this, sum_sub_distrib, s0, ← mul_sum]; ring
  have each : ∀ p, 8 * (f p * c p) = (Fintype.card M - 3 * t) * f p - t * (f p * χ (F.B m p)) + if p = m then Fintype.card M * f m else 0 := by
    intro p; by_cases k : q p = 1
    · have := hc p k; by_cases e : p = m
      · subst e; rw [if_pos rfl] at this ⊢; linear_combination f p * this
      · rw [if_neg e] at this ⊢; linear_combination f p * this
    · have e : p ≠ m := by rintro rfl; exact k qm
      rw [off p k, if_neg e]; ring
  have eq : 8 * (r ^ 2 * f m) = 2 * t * (r * f m) + Fintype.card M * f m := by
    rw [← twice, count, mul_sum, sum_congr rfl fun p _ => each p, sum_add_distrib, sum_sub_distrib, ← mul_sum, ← mul_sum, s0, pullχ, sum_ite_eq' univ m, if_pos (mem_univ m)]; ring
  have : (r - t / 2) * (r + t / 4) = 0 := by
    have k : 8 * r ^ 2 = 2 * t * r + Fintype.card M := mul_right_cancel₀ hm (by linarith)
    rw [← sq] at k; nlinarith
  rcases mul_eq_zero.1 this with k | k
  · left; linarith
  · right; linarith
theorem charged_border {t d r : ℝ} (t0 : t ≠ 0) (t2 : t ≠ 2) (hd : 4 * d = t ^ 2 - 2 * t) (hr : r = t / 2 ∨ r = -t / 4) :
    (2 * r / d = 4 / (t - 2) ∨ 2 * r / d = -2 / (t - 2)) ∧ (16 ≤ |t| → |2 * r / d| ≤ 2 / 7) := by
  have p : t - 2 ≠ 0 := sub_ne_zero.2 t2
  have d0 : d = t * (t - 2) / 4 := by linarith
  have e : 2 * r / d = 4 / (t - 2) ∨ 2 * r / d = -2 / (t - 2) := by
    rcases hr with rfl | rfl
    · left; rw [d0]; field_simp; ring
    · right; rw [d0]; field_simp; ring
  refine ⟨e, fun h => ?_⟩
  have big : 14 ≤ |t - 2| := by have := abs_sub_abs_le_abs_sub t 2; rw [abs_two] at this; linarith
  have b0 : 0 < |t - 2| := by linarith
  rcases e with e | e <;> rw [e, abs_div, div_le_div_iff₀ b0 (by norm_num)]
  · rw [abs_of_pos (by norm_num : (0 : ℝ) < 4)]; linarith
  · rw [abs_neg, abs_two]; linarith
end Memory
#print axioms Memory.near_even
#print axioms Memory.complete
#print axioms Memory.border
#print axioms Memory.row
#print axioms Memory.row_others
#print axioms Memory.row_rest
#print axioms Memory.row_border
#print axioms Memory.arf
#print axioms Memory.charged_others
#print axioms Memory.charged
#print axioms Memory.charged_border
