import Mathlib.Algebra.Order.BigOperators.Ring.Finset
import Mathlib.Data.Real.Basic
import Mathlib.Data.ZMod.Basic
import Mathlib.Tactic
/-! # No kind can be left out

Agent-written, Dec 30, 2026 (Maldacena session). Lean 4.15.0, Mathlib. Step 134: the facts of algebra under the proof that, with none favoured, all
kinds end up equally common in every frame, for the process itself. The proof with chance is on paper: related/Balance.md. Every frame.
x m is how many things there are of meaning m; `Q` is the number of pairs that make m; `seen x m` is how many things are other to m.
1. `new_sees`: what u and v make is other to all the things that mean u or v. `new_sees_le`: and it is other to no more than u and v are together.
2. `rises`: (sum of x Q)² ≤ (sum of x²)(sum of Q²), and `rises_eq`: equal only if Q keeps the proportions of x.
3. `holds_shut`: if Q keeps the proportions of x, then what two others make is there too.
4. `outsiders_see_more`: let U be shut (what two others in U make is in U), n0 in U, and w other to n0. Then w is other to more than half as many
   kinds of U as n0 is: 2 (others of w in U) ≥ (others of n0 in U) + 2.
5. `outsiders_grow`: so kinds outside U that are linked to U grow faster, for their size, than U does. -/
open Finset
set_option linter.unusedSectionVars false
namespace NoneLeftOut
variable {M : Type*} [AddCommGroup M] [Fintype M] [DecidableEq M]
/-- a comparison: symmetric, silent to itself, additive, and twice a meaning is nothing -/
structure Frame (M : Type*) [AddCommGroup M] where
  B : M → M → ZMod 2
  add : ∀ a m n, B a (m + n) = B a m + B a n
  self : ∀ a, B a a = 0
  symm : ∀ a b, B a b = B b a
  two : ∀ m : M, m + m = 0
variable {F : Frame M}
def Q (F : Frame M) (x : M → ℝ) (m : M) : ℝ := ∑ n, if F.B m n = 1 then x n * x (m + n) else 0
def seen (F : Frame M) (x : M → ℝ) (m : M) : ℝ := ∑ n, if F.B m n = 1 then x n else 0
theorem bit : ∀ a : ZMod 2, a = 0 ∨ a = 1 := by decide
theorem back (F : Frame M) (m n : M) : m + (m + n) = n := by rw [← add_assoc, F.two, zero_add]
theorem back' (F : Frame M) (m n : M) : m + n + n = m := by rw [add_assoc, F.two, add_zero]
theorem B_add' (F : Frame M) (a b m : M) : F.B (a + b) m = F.B a m + F.B b m := by rw [F.symm, F.add, F.symm m a, F.symm m b]
theorem new_sees {x : M → ℝ} (x0 : ∀ m, 0 ≤ x m) {u v : M} (h : F.B u v = 1) : x u + x v ≤ seen F x (u + v) := by
  have uv : u ≠ v := by rintro rfl; rw [F.self] at h; exact absurd h (by decide)
  have a : F.B (u + v) u = 1 := by rw [B_add' F, F.self, zero_add, F.symm]; exact h
  have b : F.B (u + v) v = 1 := by rw [B_add' F, F.self, add_zero]; exact h
  unfold seen
  have := sum_le_sum_of_subset_of_nonneg (f := fun n => if F.B (u + v) n = 1 then x n else 0) (subset_univ {u, v}) fun n _ _ => by dsimp only; split_ifs; exacts [x0 n, le_rfl]
  rw [sum_pair uv, if_pos a, if_pos b] at this; exact this
theorem new_sees_le {x : M → ℝ} (x0 : ∀ m, 0 ≤ x m) (u v : M) : seen F x (u + v) ≤ seen F x u + seen F x v := by
  unfold seen; rw [← sum_add_distrib]; refine sum_le_sum fun n _ => ?_
  have := x0 n
  rw [B_add' F]; rcases bit (F.B u n) with a | a <;> rcases bit (F.B v n) with b | b <;> rw [a, b] <;> simp <;> assumption
theorem rises (x : M → ℝ) : (∑ m, x m * Q F x m) ^ 2 ≤ (∑ m, x m ^ 2) * ∑ m, Q F x m ^ 2 := sum_mul_sq_le_sq_mul_sq _ _ _
theorem rises_eq {x : M → ℝ} (h : (∑ m, x m * Q F x m) ^ 2 = (∑ m, x m ^ 2) * ∑ m, Q F x m ^ 2) (m : M) : (∑ m, x m ^ 2) * Q F x m = (∑ m, x m * Q F x m) * x m := by
  set a := ∑ m, x m ^ 2; set b := ∑ m, x m * Q F x m; set d := ∑ m, Q F x m ^ 2
  have e : ∑ m, (a * Q F x m - b * x m) ^ 2 = a * (a * d - b ^ 2) := by
    have : ∀ m, (a * Q F x m - b * x m) ^ 2 = a ^ 2 * Q F x m ^ 2 - 2 * a * b * (x m * Q F x m) + b ^ 2 * x m ^ 2 := fun m => by ring
    simp only [this, sum_add_distrib, sum_sub_distrib, ← mul_sum]; show a ^ 2 * d - 2 * a * b * b + b ^ 2 * a = _; ring
  rw [h, sub_self, mul_zero] at e
  have := (sum_eq_zero_iff_of_nonneg fun m _ => sq_nonneg _).1 e m (mem_univ m)
  have := pow_eq_zero_iff two_ne_zero |>.1 this; linarith
theorem holds_shut {x : M → ℝ} (x0 : ∀ m, 0 ≤ x m) {l : ℝ} (keep : ∀ m, Q F x m = l * x m) {u v : M} (h : F.B u v = 1) (hu : 0 < x u) (hv : 0 < x v) : 0 < x (u + v) := by
  refine lt_of_le_of_ne (x0 _) fun z => ?_
  have k := keep (u + v); rw [← z, mul_zero] at k
  have a : F.B (u + v) u = 1 := by rw [B_add' F, F.self, zero_add, F.symm]; exact h
  have := (sum_eq_zero_iff_of_nonneg fun n _ => by split_ifs; exacts [mul_nonneg (x0 _) (x0 _), le_rfl]).1 k u (mem_univ u)
  rw [if_pos a, add_comm u v, back' F] at this; have := mul_pos hu hv; linarith
/-- **An outsider sees more than half.** -/
theorem outsiders_see_more {U : Finset M} (shut : ∀ a ∈ U, ∀ b ∈ U, F.B a b = 1 → a + b ∈ U) {n0 w : M} (h0 : n0 ∈ U) (hw : F.B w n0 = 1) :
    (U.filter fun n => F.B n0 n = 1).card + 2 ≤ 2 * (U.filter fun n => F.B w n = 1).card := by
  let S := U.filter fun n => F.B n0 n = 1
  have split : S.card = (S.filter fun n => F.B w n = 1).card + (S.filter fun n => ¬ F.B w n = 1).card := (filter_card_add_filter_neg_card_eq_card _).symm
  -- n and n0 + n: exactly one of the two is other to w
  have swap : (S.filter fun n => ¬ F.B w n = 1).card = (S.filter fun n => F.B w n = 1).card := by
    have m1 : ∀ n ∈ S, n0 + n ∈ S := fun n hn => by
      obtain ⟨a, b⟩ := mem_filter.1 hn; exact mem_filter.2 ⟨shut n0 h0 n a b, by rw [F.add, F.self, zero_add]; exact b⟩
    refine card_bij' (fun n _ => n0 + n) (fun n _ => n0 + n) (fun n hn => ?_) (fun n hn => ?_) (fun n _ => back F _ _) (fun n _ => back F _ _)
    · obtain ⟨a, b⟩ := mem_filter.1 hn; exact mem_filter.2 ⟨m1 n a, by rw [F.add, hw, (bit _).resolve_right b, add_zero]⟩
    · obtain ⟨a, b⟩ := mem_filter.1 hn; exact mem_filter.2 ⟨m1 n a, by rw [F.add, hw, b]; decide⟩
  have more : (S.filter fun n => F.B w n = 1).card + 1 ≤ (U.filter fun n => F.B w n = 1).card := by
    have no : n0 ∉ S.filter fun n => F.B w n = 1 := fun h => by have := (mem_filter.1 (mem_filter.1 h).1).2; rw [F.self] at this; exact absurd this (by decide)
    rw [← card_insert_of_not_mem no]
    refine card_le_card fun n hn => ?_
    rcases mem_insert.1 hn with rfl | hn
    · exact mem_filter.2 ⟨h0, hw⟩
    · obtain ⟨a, b⟩ := mem_filter.1 hn; exact mem_filter.2 ⟨(mem_filter.1 a).1, b⟩
  show S.card + 2 ≤ _; omega
/-- **So the outsiders grow faster.** U is shut, has at least c of each of its kinds, and each of its kinds is other to d of them. V holds kinds outside U,
each linked to U, and with w also what w and a kind of U make. Then V grows at a rate of at least c (d + 2) for its size. (U itself, if it is even and
alone, grows at c d.) -/
theorem outsiders_grow {x : M → ℝ} (x0 : ∀ m, 0 ≤ x m) {U V : Finset M} (shut : ∀ a ∈ U, ∀ b ∈ U, F.B a b = 1 → a + b ∈ U) {c : ℝ} (c0 : 0 ≤ c) (hc : ∀ n ∈ U, c ≤ x n) {d : ℕ}
    (hd : ∀ n0 ∈ U, (U.filter fun n => F.B n0 n = 1).card = d) (out : ∀ w ∈ V, w ∉ U) (link : ∀ w ∈ V, ∃ n0 ∈ U, F.B w n0 = 1) (stay : ∀ w ∈ V, ∀ n ∈ U, F.B w n = 1 → w + n ∈ V) :
    c * (d + 2) * ∑ w ∈ V, x w ≤ ∑ w ∈ V, Q F x w := by
  -- pairs with one maker in U, both orders
  have low : ∀ w ∈ V, ∑ n ∈ U, (if F.B w n = 1 then 2 * (x n * x (w + n)) else 0) ≤ Q F x w := by
    intro w hw
    let U1 := U.filter fun n => F.B w n = 1
    have inj : ∀ a ∈ U1, ∀ b ∈ U1, w + a = w + b → a = b := fun a _ b _ h => add_left_cancel h
    have dis : Disjoint U1 (U1.image fun n => w + n) := by
      rw [disjoint_left]; intro n h1 h2; obtain ⟨m, hm, e⟩ := mem_image.1 h2
      obtain ⟨a, b⟩ := mem_filter.1 hm; exact out _ (stay w hw m a b) (e ▸ (mem_filter.1 h1).1)
    have e : ∑ n ∈ U, (if F.B w n = 1 then 2 * (x n * x (w + n)) else 0) = ∑ n ∈ U1 ∪ U1.image fun n => w + n, if F.B w n = 1 then x n * x (w + n) else 0 := by
      rw [sum_union dis, sum_image inj, ← sum_filter, ← sum_add_distrib]; refine sum_congr rfl fun n hn => ?_
      have h := (mem_filter.1 hn).2
      rw [if_pos h, if_pos (by rw [F.add, F.self, zero_add]; exact h), back F]; ring
    rw [e]; exact sum_le_sum_of_subset_of_nonneg (subset_univ _) fun n _ _ => by split_ifs; exacts [mul_nonneg (x0 _) (x0 _), le_rfl]
  have turn : ∑ w ∈ V, ∑ n ∈ U, (if F.B w n = 1 then 2 * (x n * x (w + n)) else 0) = ∑ w ∈ V, ∑ n ∈ U, if F.B w n = 1 then 2 * (x n * x w) else 0 := by
    rw [sum_comm, sum_comm (s := V)]; refine sum_congr rfl fun n hn => ?_
    rw [← sum_filter, ← sum_filter]
    have m : ∀ w ∈ V.filter fun w => F.B w n = 1, w + n ∈ V.filter fun w => F.B w n = 1 := fun w hw => by
      obtain ⟨a, b⟩ := mem_filter.1 hw; exact mem_filter.2 ⟨stay w a n hn b, by rw [B_add' F, F.self, add_zero]; exact b⟩
    exact sum_nbij' (fun w => w + n) (fun w => w + n) m m (fun w _ => back' F _ _) (fun w _ => back' F _ _) fun w _ => rfl
  refine le_trans ?_ (sum_le_sum low); rw [turn, mul_sum]; refine sum_le_sum fun w hw => ?_
  obtain ⟨n0, h0, h1⟩ := link w hw
  have big := outsiders_see_more shut h0 h1; rw [hd n0 h0] at big
  have big' : (d : ℝ) + 2 ≤ 2 * (U.filter fun n => F.B w n = 1).card := by exact_mod_cast big
  have s : (U.filter fun n => F.B w n = 1).card * (2 * (c * x w)) ≤ ∑ n ∈ U, if F.B w n = 1 then 2 * (x n * x w) else 0 := by
    rw [← sum_filter, ← nsmul_eq_mul]; exact card_nsmul_le_sum _ _ _ fun n hn => by
      have := mul_le_mul_of_nonneg_right (hc n (mem_filter.1 hn).1) (x0 w); linarith
  refine le_trans ?_ s; have := mul_le_mul_of_nonneg_right big' (mul_nonneg c0 (x0 w)); linarith
end NoneLeftOut
#print axioms NoneLeftOut.new_sees
#print axioms NoneLeftOut.new_sees_le
#print axioms NoneLeftOut.rises_eq
#print axioms NoneLeftOut.holds_shut
#print axioms NoneLeftOut.outsiders_see_more
#print axioms NoneLeftOut.outsiders_grow
