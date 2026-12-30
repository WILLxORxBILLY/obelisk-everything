import Mathlib.Analysis.SpecialFunctions.Log.Basic
import Mathlib.Algebra.Order.BigOperators.Ring.Finset
import Mathlib.Data.Fintype.BigOperators
import Mathlib.Tactic
/-! # Each act alike, or each run alike? Lean 4.15.0, Mathlib. Agent-written, Dec 30, 2026. (CHAIN step 152)
One may try to do without chance and count runs instead, each run once. Then a mix counts by how many runs keep it. Let x m be the share of kind m, and P m = sum of x a · x b over the ordered pairs of others
that make m. Of n things, about n² P m comparisons are ready that make m. The runs that keep the mix x grow, for each act, like n² · exp (Φ x), with Φ x = sum of x m · log (P m / x m). (That is the usual
count with large numbers, on paper.) Here, for every finite frame and every mix:
1. `at_most`: Φ x ≤ log (2/3).
2. `only_there`: and = only if, among the kinds that are there, being silent carries over: one pair and its copies.
3. `one_pair`: on one pair, evenly mixed, it is log (2/3).
So nearly all runs crowd onto one pair and its copies, while with each act alike all kinds of the frame become equally common. -/
open Finset
namespace EachRunAlike
set_option linter.unusedSectionVars false
structure Frame (V : Type) where
  add : V → V → V
  other : V → V → Bool
  symm : ∀ p r, other p r = other r p
  /-- a kind is other to none or to two of a, b, a + b -/
  sum : ∀ c a b, other c (add a b) = xor (other c a) (other c b)
variable {V : Type} [Fintype V] [DecidableEq V] (F : Frame V) (x : V → ℝ)
/-- the share of what is other to m -/
def off (m : V) : ℝ := ∑ c, if F.other c m = true then x c else 0
/-- the part of the pairs that makes m -/
def makes (m : V) : ℝ := ∑ a, ∑ b, if F.other a b = true ∧ F.add a b = m then x a * x b else 0
noncomputable def rate : ℝ := ∑ m, x m * Real.log (makes F x m / x m)
variable {F x}
/-- on a line the three shares of others add up to 2 at most: 2 less twice what is silent to all three -/
theorem on_line (one : ∑ m, x m = 1) {a b : V} : off F x a + off F x b + off F x (F.add a b) = 2 - 2 * ∑ c, if F.other c a = false ∧ F.other c b = false then x c else 0 := by
  have : ∑ c, ((if F.other c a = true then x c else 0) + (if F.other c b = true then x c else 0) + (if F.other c (F.add a b) = true then x c else 0) + 2 * (if F.other c a = false ∧ F.other c b = false then x c else 0)) = ∑ c, 2 * x c := by
    refine sum_congr rfl fun c _ => ?_
    rw [F.sum]; cases F.other c a <;> cases F.other c b <;> simp <;> ring
  rw [sum_add_distrib, sum_add_distrib, sum_add_distrib, ← mul_sum, ← mul_sum, one] at this
  unfold off; linarith
theorem point (s : ℝ) (s0 : 0 ≤ s) : 3 / 2 * s * Real.exp (2 / 3 - s) ≤ 2 / 3 + s / 2 := by
  have a : 1 / 3 + s ≤ Real.exp (s - 2 / 3) := by have := Real.add_one_le_exp (s - 2 / 3); linarith
  have b : Real.exp (2 / 3 - s) * Real.exp (s - 2 / 3) = 1 := by rw [← Real.exp_add]; simp
  have e := Real.exp_pos (2 / 3 - s)
  have c : Real.exp (2 / 3 - s) * (1 / 3 + s) ≤ 1 := by have := mul_le_mul_of_nonneg_left a e.le; linarith
  have d : 0 < 1 / 3 + s := by linarith
  have k : 3 / 2 * s ≤ (2 / 3 + s / 2) * (1 / 3 + s) := by nlinarith [sq_nonneg (s - 2 / 3)]
  calc 3 / 2 * s * Real.exp (2 / 3 - s) ≤ (2 / 3 + s / 2) * (1 / 3 + s) * Real.exp (2 / 3 - s) := mul_le_mul_of_nonneg_right k e.le
    _ = (2 / 3 + s / 2) * (Real.exp (2 / 3 - s) * (1 / 3 + s)) := by ring
    _ ≤ (2 / 3 + s / 2) * 1 := mul_le_mul_of_nonneg_left c (by linarith)
    _ = _ := by ring
/-- what the pairs lose on a line that some kind is silent to -/
noncomputable def loss (F : Frame V) (x : V → ℝ) (a b : V) : ℝ := x a * x b * (Real.exp ((2 - off F x a - off F x b) / 2) - Real.exp (off F x (F.add a b) / 2))
theorem loss_nonneg (x0 : ∀ m, 0 ≤ x m) (one : ∑ m, x m = 1) (a b : V) : 0 ≤ loss F x a b := by
  have h := on_line (F := F) one (a := a) (b := b)
  have n : 0 ≤ ∑ c, if F.other c a = false ∧ F.other c b = false then x c else 0 := sum_nonneg fun c _ => by split_ifs; exacts [x0 c, le_rfl]
  exact mul_nonneg (mul_nonneg (x0 a) (x0 b)) (sub_nonneg.2 (Real.exp_le_exp.2 (by linarith)))
/-- the whole estimate, with what is lost -/
theorem bound (x0 : ∀ m, 0 ≤ x m) (one : ∑ m, x m = 1) (go : ∀ m, 0 < x m → 0 < makes F x m) :
    rate F x + 3 / 2 * Real.exp (-(1 / 3)) * ∑ a, ∑ b, (if F.other a b = true then loss F x a b else 0) ≤ Real.log (2 / 3) := by
  set s := off F x with hs
  have s0 : ∀ m, 0 ≤ s m := fun m => sum_nonneg fun c _ => by split_ifs; exacts [x0 c, le_rfl]
  set l : ℝ := 2 / 3 * Real.exp (1 / 3) with hl
  have l0 : 0 < l := by positivity
  have li : 1 / l = 3 / 2 * Real.exp (-(1 / 3)) := by rw [hl, Real.exp_neg]; field_simp
  -- each kind by log t ≤ t − 1
  have each : ∀ m, x m * Real.log (makes F x m / x m) ≤ 1 / l * (makes F x m * Real.exp (s m / 2)) + x m * (Real.log (2 / 3) + 1 / 3 - 1 - s m / 2) := by
    intro m
    have mk0 : 0 ≤ makes F x m := sum_nonneg fun a _ => sum_nonneg fun b _ => by split_ifs; exacts [mul_nonneg (x0 a) (x0 b), le_rfl]
    rcases (x0 m).eq_or_lt with z | p
    · rw [← z]; simp only [zero_mul, add_zero]; exact mul_nonneg (by positivity) (mul_nonneg mk0 (Real.exp_pos _).le)
    · have q := go m p
      have e : Real.log (makes F x m / x m) = Real.log (makes F x m * Real.exp (s m / 2) / (x m * l)) + (Real.log (2 / 3) + 1 / 3 - s m / 2) := by
        have a1 : Real.log (makes F x m * Real.exp (s m / 2) / (x m * l)) = Real.log (makes F x m * Real.exp (s m / 2)) - Real.log (x m * l) := Real.log_div (by positivity) (by positivity)
        have a2 : Real.log (makes F x m * Real.exp (s m / 2)) = Real.log (makes F x m) + s m / 2 := by rw [Real.log_mul q.ne' (Real.exp_pos _).ne', Real.log_exp]
        have a3 : Real.log (x m * l) = Real.log (x m) + (Real.log (2 / 3) + 1 / 3) := by rw [Real.log_mul p.ne' l0.ne', hl, Real.log_mul (by norm_num) (Real.exp_pos _).ne', Real.log_exp]
        rw [Real.log_div q.ne' p.ne', a1, a2, a3]; ring
      have t := Real.log_le_sub_one_of_pos (show 0 < makes F x m * Real.exp (s m / 2) / (x m * l) by positivity)
      rw [e]
      calc x m * (_ + _) ≤ x m * ((makes F x m * Real.exp (s m / 2) / (x m * l) - 1) + (Real.log (2 / 3) + 1 / 3 - s m / 2)) := mul_le_mul_of_nonneg_left (by linarith) p.le
        _ = _ := by field_simp; ring
  have all := sum_le_sum fun m (_ : m ∈ univ) => each m
  rw [sum_add_distrib, ← mul_sum] at all
  -- the pairs, by what they make
  have pr : ∑ m, makes F x m * Real.exp (s m / 2) = ∑ a, ∑ b, if F.other a b = true then x a * x b * Real.exp (s (F.add a b) / 2) else 0 := by
    unfold makes; simp only [sum_mul]; rw [sum_comm]; refine sum_congr rfl fun a _ => ?_; rw [sum_comm]; refine sum_congr rfl fun b _ => ?_
    by_cases o : F.other a b = true
    · simp only [o, true_and, if_true]; rw [sum_eq_single (F.add a b)]
      · simp
      · intro m _ ne; rw [if_neg (Ne.symm ne), zero_mul]
      · intro h; exact absurd (mem_univ _) h
    · simp [o]
  have sp : ∑ a, ∑ b, (if F.other a b = true then x a * x b * Real.exp (s (F.add a b) / 2) else 0) + ∑ a, ∑ b, (if F.other a b = true then loss F x a b else 0)
      = ∑ a, ∑ b, if F.other a b = true then x a * x b * Real.exp ((2 - s a - s b) / 2) else 0 := by
    rw [← sum_add_distrib]; refine sum_congr rfl fun a _ => ?_; rw [← sum_add_distrib]; refine sum_congr rfl fun b _ => ?_
    split_ifs
    · unfold loss; rw [← hs]; ring
    · ring
  -- 2 u v ≤ u² + v²
  have am : ∑ a, ∑ b, (if F.other a b = true then x a * x b * Real.exp ((2 - s a - s b) / 2) else 0) ≤ ∑ a, x a * s a * Real.exp (1 - s a) := by
    have h1 : ∀ a b, (if F.other a b = true then x a * x b * Real.exp ((2 - s a - s b) / 2) else 0) ≤ (if F.other a b = true then x a * x b * Real.exp (1 - s a) else 0) / 2 + (if F.other a b = true then x a * x b * Real.exp (1 - s b) else 0) / 2 := by
      intro a b; split_ifs
      · have e1 : Real.exp ((2 - s a - s b) / 2) = Real.exp ((1 - s a) / 2) * Real.exp ((1 - s b) / 2) := by rw [← Real.exp_add]; congr 1; ring
        have e2 : Real.exp (1 - s a) = Real.exp ((1 - s a) / 2) ^ 2 := by rw [← Real.exp_nat_mul]; congr 1; push_cast; ring
        have e3 : Real.exp (1 - s b) = Real.exp ((1 - s b) / 2) ^ 2 := by rw [← Real.exp_nat_mul]; congr 1; push_cast; ring
        rw [e1, e2, e3]; nlinarith [mul_nonneg (mul_nonneg (x0 a) (x0 b)) (sq_nonneg (Real.exp ((1 - s a) / 2) - Real.exp ((1 - s b) / 2)))]
      · simp
    have h2 : ∑ a, ∑ b, (if F.other a b = true then x a * x b * Real.exp (1 - s a) else 0) = ∑ a, x a * s a * Real.exp (1 - s a) := by
      refine sum_congr rfl fun a _ => ?_
      rw [hs]; unfold off; rw [mul_sum, sum_mul]; refine sum_congr rfl fun b _ => ?_; rw [F.symm a b]; split_ifs <;> ring
    have h3 : ∑ a, ∑ b, (if F.other a b = true then x a * x b * Real.exp (1 - s b) else 0) = ∑ a, x a * s a * Real.exp (1 - s a) := by
      rw [sum_comm, ← h2]; refine sum_congr rfl fun b _ => sum_congr rfl fun a _ => ?_; rw [F.symm a b]; split_ifs <;> ring
    refine (sum_le_sum fun a _ => sum_le_sum fun b _ => h1 a b).trans (le_of_eq ?_)
    simp only [sum_add_distrib, ← sum_div]; rw [h2, h3]; ring
  have pt : 1 / l * ∑ a, x a * s a * Real.exp (1 - s a) ≤ ∑ a, x a * (2 / 3 + s a / 2) := by
    rw [mul_sum]; refine sum_le_sum fun a _ => ?_
    have e : 1 / l * (x a * s a * Real.exp (1 - s a)) = x a * (3 / 2 * s a * Real.exp (2 / 3 - s a)) := by
      rw [li, show (2 : ℝ) / 3 - s a = -(1 / 3) + (1 - s a) by ring, Real.exp_add]; ring
    rw [e]; exact mul_le_mul_of_nonneg_left (point (s a) (s0 a)) (x0 a)
  have fin : ∑ a, x a * (2 / 3 + s a / 2) + ∑ m, x m * (Real.log (2 / 3) + 1 / 3 - 1 - s m / 2) = Real.log (2 / 3) := by
    have e : ∀ m, x m * (2 / 3 + s m / 2) + x m * (Real.log (2 / 3) + 1 / 3 - 1 - s m / 2) = x m * Real.log (2 / 3) := fun m => by ring
    rw [← sum_add_distrib, sum_congr rfl fun m _ => e m, ← sum_mul, one, one_mul]
  have il : 0 ≤ 1 / l := by positivity
  rw [← li]
  have st := mul_le_mul_of_nonneg_left am il
  rw [← sp, mul_add, ← pr] at st
  unfold rate; linarith
/-- **1. At most log (2/3),** for every mix in every finite frame. (`go`: each kind that is there can be made from what is there.) -/
theorem at_most (x0 : ∀ m, 0 ≤ x m) (one : ∑ m, x m = 1) (go : ∀ m, 0 < x m → 0 < makes F x m) : rate F x ≤ Real.log (2 / 3) := by
  have h := bound x0 one go
  have n : 0 ≤ ∑ a, ∑ b, (if F.other a b = true then loss F x a b else 0) := sum_nonneg fun a _ => sum_nonneg fun b _ => by split_ifs; exacts [loss_nonneg x0 one a b, le_rfl]
  have := mul_nonneg (by positivity : 0 ≤ 3 / 2 * Real.exp (-(1 / 3))) n; linarith
/-- **2. Only on one pair and its copies:** if the most is reached, being silent carries over among the kinds that are there. -/
theorem only_there (x0 : ∀ m, 0 ≤ x m) (one : ∑ m, x m = 1) (go : ∀ m, 0 < x m → 0 < makes F x m) (h : rate F x = Real.log (2 / 3)) :
    ∀ a b c, 0 < x a → 0 < x b → 0 < x c → F.other a c = false → F.other c b = false → F.other a b = false := by
  intro a b c ha hb hc s1 s2
  by_contra o; rw [Bool.not_eq_false] at o
  have B := bound x0 one go
  have nn : ∀ a b, 0 ≤ (if F.other a b = true then loss F x a b else 0) := fun a b => by split_ifs; exacts [loss_nonneg x0 one a b, le_rfl]
  have lt : 0 < loss F x a b := by
    have l := on_line (F := F) one (a := a) (b := b)
    have p : 0 < ∑ c, if F.other c a = false ∧ F.other c b = false then x c else 0 :=
      sum_pos' (fun c _ => by split_ifs; exacts [x0 c, le_rfl]) ⟨c, mem_univ _, by rw [if_pos ⟨by rw [F.symm]; exact s1, s2⟩]; exact hc⟩
    exact mul_pos (mul_pos ha hb) (sub_pos.2 (Real.exp_lt_exp.2 (by linarith)))
  have : 0 < ∑ a, ∑ b, (if F.other a b = true then loss F x a b else 0) :=
    sum_pos' (fun a _ => sum_nonneg fun b _ => nn a b) ⟨a, mem_univ _, sum_pos' (fun b _ => nn a b) ⟨b, mem_univ _, by rw [if_pos o]; exact lt⟩⟩
  have := mul_pos (by positivity : 0 < 3 / 2 * Real.exp (-(1 / 3))) this; linarith
/-! ## One pair reaches it -/
def pair : Frame (Bool × Bool) where
  add m n := (xor m.1 n.1, xor m.2 n.2)
  other m n := xor (m.1 && n.2) (m.2 && n.1)
  symm := by decide
  sum := by decide
/-- x, y and x + y, a third each -/
noncomputable def third : Bool × Bool → ℝ := fun m => if m = (false, false) then 0 else 1 / 3
theorem one_pair : rate pair third = Real.log (2 / 3) := by
  have mk : ∀ m : Bool × Bool, m ≠ (false, false) → makes pair third m = 2 / 9 := by
    intro m hm
    rcases m with ⟨_ | _, _ | _⟩
    · exact absurd rfl hm
    all_goals simp [makes, pair, third, Fintype.sum_prod_type]; norm_num
  unfold rate
  rw [Fintype.sum_prod_type]; simp only [Fintype.sum_bool]
  rw [mk (true, true) (by decide), mk (true, false) (by decide), mk (false, true) (by decide)]
  simp only [third]; norm_num; ring
end EachRunAlike
#print axioms EachRunAlike.at_most
#print axioms EachRunAlike.only_there
#print axioms EachRunAlike.one_pair
