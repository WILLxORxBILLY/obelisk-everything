import Mathlib
/-! # While there is room, news does not grow. Lean 4.15.0, Mathlib v4.15.0. Agent-written, Jan 2, 2027. Ellis session, run 88, fourth part.
Each layer is made by itself: every depth takes two things of the last one and lets one act on the other. V: the meanings, B: the comparison. A layer is known by its shares p: which part of it means v. -/
open Finset
set_option linter.unusedSectionVars false
namespace Room
variable {V : Type*} [AddCommGroup V] [Module (ZMod 2) V] [Fintype V] [DecidableEq V] (B : V →ₗ[ZMod 2] V →ₗ[ZMod 2] ZMod 2)
def act (v w : V) : V := w + B v w • v
def Share (p : V → ℝ) : Prop := (∀ v, 0 ≤ p v) ∧ ∑ v, p v = 1
def news (p q : V → ℝ) : ℝ := ∑ v, |p v - q v|
/-- the next depth -/
def next (p : V → ℝ) : V → ℝ := fun w => ∑ v, p v * p (act B v w)
/-- the part of the things that v changes -/
def touched (p : V → ℝ) (v : V) : ℝ := ∑ w, if B v w = 1 then p w else 0
variable (self : ∀ a, B a a = 0) (two : ∀ a b, B a b = B b a)
theorem bit (x : ZMod 2) : x = 0 ∨ x = 1 := by revert x; decide
include self in
theorem undo (v w : V) : act B v (act B v w) = w := by
  have t : ∀ y : V, y + y = 0 := fun y => by rw [← two_smul (ZMod 2) y, show (2 : ZMod 2) = 0 from rfl, zero_smul]
  simp only [act, map_add, map_smul, self, smul_zero, add_zero]; rw [add_assoc, t, add_zero]
def perm (v : V) : Equiv.Perm V := ⟨act B v, act B v, undo B self v, undo B self v⟩
include self in
theorem move (v : V) (f : V → ℝ) : ∑ w, f (act B v w) = ∑ w, f w := Equiv.sum_comp (perm B self v) f
include self in
theorem next_share (p : V → ℝ) (h : Share p) : Share (next B p) := by
  refine ⟨fun w => sum_nonneg fun v _ => mul_nonneg (h.1 v) (h.1 _), ?_⟩
  simp only [next]; rw [sum_comm]
  rw [sum_congr rfl fun v _ => show ∑ w, p v * p (act B v w) = p v by rw [← mul_sum, move B self v p, h.2, mul_one], h.2]
theorem touched_nonneg (p : V → ℝ) (h : ∀ v, 0 ≤ p v) (v : V) : 0 ≤ touched B p v := sum_nonneg fun w _ => by split_ifs; exacts [h w, le_rfl]
include self in
/-- **1. The news of the next depth.** If no thing that can occur changes more than the part K of all things, the news becomes at most 1 + 2 K times as large. Not two times: where nothing is touched, it all cancels. -/
theorem next_news (p q : V → ℝ) (hp : Share p) (hq : Share q) (A : V → Prop) (inA : ∀ v, ¬ A v → p v = 0 ∧ q v = 0) (K : ℝ) (k : ∀ v, A v → touched B p v ≤ K) : news (next B p) (next B q) ≤ (1 + 2 * K) * news p q := by
  have a : ∀ w, |next B p w - next B q w| ≤ ∑ v, (|p v - q v| * |p (act B v w) - p w| + q v * |p (act B v w) - q (act B v w)|) := fun w => by
    have z : ∑ v, (p v - q v) * p w = 0 := by rw [← sum_mul, sum_sub_distrib, hp.2, hq.2, sub_self, zero_mul]
    have e : next B p w - next B q w = ∑ v, ((p v - q v) * (p (act B v w) - p w) + q v * (p (act B v w) - q (act B v w))) := by
      have : next B p w - next B q w = next B p w - next B q w - ∑ v, (p v - q v) * p w := by rw [z, sub_zero]
      rw [this]; simp only [next]; rw [← sum_sub_distrib, ← sum_sub_distrib]; exact sum_congr rfl fun v _ => by ring
    rw [e]; refine (abs_sum_le_sum_abs _ _).trans (sum_le_sum fun v _ => (abs_add _ _).trans (le_of_eq ?_))
    rw [abs_mul, abs_mul, abs_of_nonneg (hq.1 v)]
  have one : ∀ v, ∑ w, |p (act B v w) - p w| ≤ 2 * touched B p v := fun v => by
    have b : ∀ w, |p (act B v w) - p w| ≤ (if B v (act B v w) = 1 then p (act B v w) else 0) + (if B v w = 1 then p w else 0) := fun w => by
      have i : B v (act B v w) = B v w := by simp [act, self]
      rw [i]; rcases bit (B v w) with h | h
      · simp [act, h]
      · simp only [h, if_true]; rw [abs_le]; constructor <;> linarith [hp.1 w, hp.1 (act B v w)]
    refine (sum_le_sum fun w _ => b w).trans (le_of_eq ?_)
    rw [sum_add_distrib, move B self v fun x => if B v x = 1 then p x else 0]; simp only [touched]; ring
  calc news (next B p) (next B q) ≤ ∑ w, ∑ v, (|p v - q v| * |p (act B v w) - p w| + q v * |p (act B v w) - q (act B v w)|) := sum_le_sum fun w _ => a w
    _ = ∑ v, |p v - q v| * ∑ w, |p (act B v w) - p w| + ∑ v, q v * news p q := by
      rw [sum_comm]; simp only [sum_add_distrib]; congr 1
      · exact sum_congr rfl fun v _ => by rw [mul_sum]
      · exact sum_congr rfl fun v _ => by rw [← mul_sum, move B self v fun x => |p x - q x|]; rfl
    _ ≤ ∑ v, |p v - q v| * (2 * K) + news p q := by
      refine add_le_add (sum_le_sum fun v _ => ?_) (le_of_eq (by rw [← sum_mul, hq.2, one_mul]))
      by_cases h : A v
      · exact mul_le_mul_of_nonneg_left ((one v).trans (by linarith [k v h])) (abs_nonneg _)
      · rw [(inA v h).1, (inA v h).2]; simp
    _ = (1 + 2 * K) * news p q := by rw [← sum_mul]; simp only [news]; ring
include self two in
/-- **2. What is touched at the next depth.** -/
theorem next_touched (p : V → ℝ) (hp : Share p) (A : V → Prop) (inA : ∀ v, ¬ A v → p v = 0) (K : ℝ) (k : ∀ v, A v → touched B p v ≤ K) (v : V) : touched B (next B p) v ≤ touched B p v * (1 + K) := by
  have e : touched B (next B p) v = ∑ u, p u * ∑ x, if B v (act B u x) = 1 then p x else 0 := by
    simp only [touched, next]
    have : ∀ w, (if B v w = 1 then ∑ u, p u * p (act B u w) else 0) = ∑ u, p u * (if B v w = 1 then p (act B u w) else 0) := fun w => by split_ifs <;> simp
    rw [sum_congr rfl fun w _ => this w, sum_comm]
    refine sum_congr rfl fun u _ => ?_
    rw [← mul_sum, ← move B self u fun w => if B v w = 1 then p (act B u w) else 0]
    exact congrArg _ (sum_congr rfl fun x _ => by rw [undo B self])
  have b : ∀ u, ∑ x, (if B v (act B u x) = 1 then p x else 0) ≤ touched B p v + if B v u = 1 then touched B p u else 0 := fun u => by
    have : ∀ x, (if B v (act B u x) = 1 then p x else 0) ≤ (if B v x = 1 then p x else 0) + if B v u = 1 then (if B u x = 1 then p x else 0) else 0 := fun x => by
      have i : B v (act B u x) = B v x + B u x * B v u := by simp [act]
      rw [i]; have := hp.1 x
      rcases bit (B v x) with a | a <;> rcases bit (B u x) with c | c <;> rcases bit (B v u) with d | d <;> simp [a, c, d, this]
    refine (sum_le_sum fun x _ => this x).trans (le_of_eq ?_)
    rw [sum_add_distrib]; congr 1; split_ifs <;> simp [touched]
  rw [e]
  calc _ ≤ ∑ u, p u * (touched B p v + if B v u = 1 then touched B p u else 0) := sum_le_sum fun u _ => mul_le_mul_of_nonneg_left (b u) (hp.1 u)
    _ ≤ ∑ u, (p u * touched B p v + (if B v u = 1 then p u else 0) * K) := sum_le_sum fun u _ => by
      by_cases h : A u
      · rw [mul_add]; refine add_le_add_left ?_ _; split_ifs
        · exact mul_le_mul_of_nonneg_left (k u h) (hp.1 u)
        · simp
      · rw [inA u h]; simp
    _ = touched B p v * (1 + K) := by rw [sum_add_distrib, ← sum_mul, ← sum_mul, hp.2]; simp only [touched]; ring
/-- a new thing touches at most what its two makers touch -/
theorem made_touches (p : V → ℝ) (h : ∀ v, 0 ≤ p v) (a b : V) : touched B p (act B b a) ≤ touched B p a + touched B p b := by
  simp only [touched]; rw [← sum_add_distrib]
  refine sum_le_sum fun w _ => ?_
  have i : B (act B b a) w = B a w + B b a * B b w := by simp [act]
  rw [i]; have := h w
  rcases bit (B a w) with x | x <;> rcases bit (B b w) with y | y <;> rcases bit (B b a) with z | z <;> simp [x, y, z, this]
/-- the bound on what one thing can touch, depth by depth -/
def reach (k0 : ℝ) : ℕ → ℝ | 0 => k0 | t+1 => 2 * reach k0 t * (1 + reach k0 t)
theorem reach_nonneg (k0 : ℝ) (h : 0 ≤ k0) (t : ℕ) : 0 ≤ reach k0 t := by induction t with
  | zero => exact h
  | succ t ih => simp only [reach]; positivity
/-- what can occur at a depth -/
def At (S : V → Prop) : ℕ → V → Prop | 0, v => S v | t+1, v => ∃ a b, At S t a ∧ At S t b ∧ v = act B b a
include self two in
/-- **3. All the news up to a depth.** Two worlds with the same starts S and other shares of them. If no start touches more than the part k0, the news at depth t is at most e^(2 reach) times the first news. -/
theorem all_news (S : V → Prop) (p q : ℕ → V → ℝ) (hp : Share (p 0)) (hq : Share (q 0)) (mp : ∀ t, p (t+1) = next B (p t)) (mq : ∀ t, q (t+1) = next B (q t)) (sp : ∀ v, ¬ S v → p 0 v = 0 ∧ q 0 v = 0) (k0 : ℝ) (h0 : 0 ≤ k0) (k : ∀ v, S v → touched B (p 0) v ≤ k0) (t : ℕ) : news (p t) (q t) ≤ Real.exp (2 * reach k0 t) * news (p 0) (q 0) := by
  have sh : ∀ t, Share (p t) ∧ Share (q t) := fun t => by induction t with
    | zero => exact ⟨hp, hq⟩
    | succ t ih => rw [mp, mq]; exact ⟨next_share B self _ ih.1, next_share B self _ ih.2⟩
  have occ : ∀ t v, ¬ At B S t v → p t v = 0 ∧ q t v = 0 := fun t => by induction t with
    | zero => exact sp
    | succ t ih =>
      intro v h
      have : ∀ f : V → ℝ, (∀ v, ¬ At B S t v → f v = 0) → next B f v = 0 := fun f hf => sum_eq_zero fun u _ => by
        by_cases hu : At B S t u
        · have : ¬ At B S t (act B u v) := fun hv => h ⟨act B u v, u, hv, hu, (undo B self u v).symm⟩
          rw [hf _ this, mul_zero]
        · rw [hf _ hu, zero_mul]
      rw [mp, mq]; exact ⟨this _ fun v h => (ih v h).1, this _ fun v h => (ih v h).2⟩
  have tou : ∀ t v, At B S t v → touched B (p t) v ≤ reach k0 t := fun t => by induction t with
    | zero => exact k
    | succ t ih =>
      rintro _ ⟨a, b, ha, hb, rfl⟩
      have n := reach_nonneg k0 h0 t
      rw [mp]
      refine (next_touched B self two (p t) (sh t).1 (At B S t) (fun v h => (occ t v h).1) _ ih _).trans ?_
      have := made_touches B (p t) (sh t).1.1 a b; have := ih a ha; have := ih b hb
      simp only [reach]; exact mul_le_mul_of_nonneg_right (by linarith) (by linarith)
  have sum : ∀ t, ∑ s ∈ range t, reach k0 s ≤ reach k0 t := fun t => by induction t with
    | zero => simpa using h0
    | succ t ih => rw [sum_range_succ]; have n := reach_nonneg k0 h0 t; simp only [reach]; nlinarith
  have n0 : 0 ≤ news (p 0) (q 0) := sum_nonneg fun _ _ => abs_nonneg _
  have main : news (p t) (q t) ≤ Real.exp (2 * ∑ s ∈ range t, reach k0 s) * news (p 0) (q 0) := by
    induction t with
    | zero => simp
    | succ t ih =>
      have n := reach_nonneg k0 h0 t
      have st := next_news B self (p t) (q t) (sh t).1 (sh t).2 (At B S t) (occ t) _ (tou t)
      rw [mp, mq, sum_range_succ, mul_add, Real.exp_add]
      have x := Real.add_one_le_exp (2 * reach k0 t)
      calc _ ≤ (1 + 2 * reach k0 t) * news (p t) (q t) := st
        _ ≤ Real.exp (2 * reach k0 t) * (Real.exp (2 * ∑ s ∈ range t, reach k0 s) * news (p 0) (q 0)) := mul_le_mul (by linarith) ih (sum_nonneg fun _ _ => abs_nonneg _) (Real.exp_pos _).le
        _ = _ := by ring
  exact main.trans (mul_le_mul_of_nonneg_right (Real.exp_le_exp.2 (by linarith [sum t])) n0)
/-- **4. How long that lasts.** As long as the 2^t starts in a thing, times two, times the part that one start touches, are no more than 1. -/
theorem how_long (k0 : ℝ) (h0 : 0 ≤ k0) (t : ℕ) (h : 2 ^ (t+1) * k0 ≤ 1) : reach k0 t ≤ 1 := by
  have main : ∀ s, s ≤ t → reach k0 s * (1 - 2 ^ s * k0) ≤ 2 ^ s * k0 := fun s => by induction s with
    | zero => intro _; simp only [reach, pow_zero, one_mul]; nlinarith
    | succ s ih =>
      intro l
      have i := ih (by omega); have n := reach_nonneg k0 h0 s
      have X0 : 0 ≤ 2 ^ s * k0 := by positivity
      have X1 : 2 * (2 ^ s * k0) ≤ 1 := by
        have : (2:ℝ) ^ (s+1) ≤ 2 ^ (t+1) := pow_le_pow_right₀ (by norm_num) (by omega)
        have := mul_le_mul_of_nonneg_right this h0; rw [pow_succ] at this; linarith
      set X := 2 ^ s * k0 with hX; set r := reach k0 s with hr
      have e : 2 ^ (s+1) * k0 = 2 * X := by rw [hX, pow_succ]; ring
      rw [e]; simp only [reach]; rw [← hr]
      have a : r * (1 - X) * ((1 - X) + r * (1 - X)) ≤ X * 1 := mul_le_mul i (by linarith) (by have := mul_nonneg n (show 0 ≤ 1 - X by linarith); linarith) X0
      have b : 0 ≤ r * (1 + r) * X ^ 2 := by positivity
      nlinarith
  have m := main t le_rfl; have n := reach_nonneg k0 h0 t
  have x : 2 * (2 ^ t * k0) ≤ 1 := by rw [pow_succ] at h; linarith
  have y : 0 ≤ 2 ^ t * k0 := by positivity
  nlinarith
include self two in
/-- **5. While there is room, news does not grow by a factor for each depth.** In all those depths together it becomes at most e^2, less than 7.4 times as large. -/
theorem while_there_is_room (S : V → Prop) (p q : ℕ → V → ℝ) (hp : Share (p 0)) (hq : Share (q 0)) (mp : ∀ t, p (t+1) = next B (p t)) (mq : ∀ t, q (t+1) = next B (q t)) (sp : ∀ v, ¬ S v → p 0 v = 0 ∧ q 0 v = 0) (k0 : ℝ) (h0 : 0 ≤ k0) (k : ∀ v, S v → touched B (p 0) v ≤ k0) (t : ℕ) (room : 2 ^ (t+1) * k0 ≤ 1) : news (p t) (q t) ≤ Real.exp 2 * news (p 0) (q 0) := by
  refine (all_news B self two S p q hp hq mp mq sp k0 h0 k t).trans (mul_le_mul_of_nonneg_right (Real.exp_le_exp.2 ?_) (sum_nonneg fun _ _ => abs_nonneg _))
  linarith [how_long k0 h0 t room]
end Room
#print axioms Room.next_news
#print axioms Room.next_touched
#print axioms Room.all_news
#print axioms Room.how_long
#print axioms Room.while_there_is_room
