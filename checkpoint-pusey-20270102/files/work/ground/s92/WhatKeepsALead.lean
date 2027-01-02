import Mathlib.Algebra.BigOperators.Ring
import Mathlib.Algebra.Order.BigOperators.Ring.Finset
import Mathlib.Data.Fintype.BigOperators
import Mathlib.Analysis.SpecificLimits.Basic
import Mathlib.Tactic
/-! # What would keep one sign ahead? Lean 4.15.0, Mathlib. Agent-written, Dec 30, 2026. (CHAIN step 142)
Step 138: if every ready comparison is as likely as any other, neither sign stays ahead. Here the chance may favour something. The law is that of step 132 for large starts, taken in steps of
any sizes h n ≥ 0: each kind grows by what two others make, and [u, v] counts W a b o times, where a, b are the signs of u and v and o is the sign of the order. The sign of [u, v] is a + b + o.
Every finite frame; of the sign of the order only this is used: for two others it is opposite for [u, v] and [v, u].
1. `lead_dies`: W reads the order only, and neither order is excluded: whatever lead there is at the start, as a share it goes to nothing.
2. `makers_do_nothing`: W reads the signs of the two makers, the same for both orders: the net of every kind stays that of the start.
3. `one_order_only`: one order is never done: if all start items have the sign +, all that is ever made has it.
4. `favour_what_is_made`: W reads the sign of what is made: the share of the lead goes to (v₊ − v₋) / (v₊ + v₋). -/
open Finset Filter Topology
namespace WhatKeepsALead
set_option linter.unusedSectionVars false
structure Frame (V : Type) where
  add : V → V → V
  other : V → V → Bool
  sg : V → V → Bool
  comm : ∀ p r, add p r = add r p
  symm : ∀ p r, other p r = other r p
  anti : ∀ p r, other p r = true → sg r p = !sg p r
variable {V : Type} [Fintype V] [DecidableEq V] (F : Frame V)
/-- how much there is of each meaning, with each sign (false: +, true: −) -/
abbrev Amount (V : Type) := V → Bool → ℝ
/-- what is made with meaning m and sign s, when [u, v] counts W a b o times -/
def makes (W : Bool → Bool → Bool → ℝ) (A : Amount V) (m : V) (s : Bool) : ℝ :=
  ∑ p, ∑ r, if F.other p r = true ∧ F.add p r = m then ∑ a, ∑ b, (if xor (xor a b) (F.sg p r) = s then A p a * A r b * W a b (F.sg p r) else 0) else 0
/-- the growth, in steps of size h n -/
def grow (W : Bool → Bool → Bool → ℝ) (h : ℕ → ℝ) (A : Amount V) : ℕ → Amount V
  | 0 => A
  | n + 1 => fun m s => grow W h A n m s + h n * makes F W (grow W h A n) m s
def tot (A : Amount V) (m : V) : ℝ := A m false + A m true
def net (A : Amount V) (m : V) : ℝ := A m false - A m true
/-- the sum over the ordered pairs of others that make m -/
def over (m : V) (f : V → V → ℝ) : ℝ := ∑ p, ∑ r, if F.other p r = true ∧ F.add p r = m then f p r else 0
theorem over_swap (m : V) (f : V → V → ℝ) : over F m f = over F m fun p r => f r p := by
  unfold over; rw [sum_comm]; refine sum_congr rfl fun p _ => sum_congr rfl fun r _ => ?_
  rw [F.symm r p, F.comm r p]
/-- both orders together -/
theorem over_mean (m : V) (f g : V → V → ℝ) (h : ∀ p r, F.other p r = true → f p r + f r p = 2 * g p r) : over F m f = over F m g := by
  have a : over F m f + over F m f = 2 * over F m g := by
    nth_rewrite 2 [over_swap]
    unfold over; rw [mul_sum, ← sum_add_distrib]; refine sum_congr rfl fun p _ => ?_
    rw [mul_sum, ← sum_add_distrib]; refine sum_congr rfl fun r _ => ?_
    split_ifs with q
    · exact h p r q.1
    · ring
  linarith
theorem over_mul (m : V) (c : ℝ) (f : V → V → ℝ) : over F m (fun p r => c * f p r) = c * over F m f := by
  unfold over; rw [mul_sum]; refine sum_congr rfl fun p _ => ?_; rw [mul_sum]; refine sum_congr rfl fun r _ => ?_; split_ifs <;> ring
theorem over_le (m : V) (f g : V → V → ℝ) (h : ∀ p r, f p r ≤ g p r) : over F m f ≤ over F m g := by
  unfold over; refine sum_le_sum fun p _ => sum_le_sum fun r _ => ?_; split_ifs
  · exact h p r
  · exact le_rfl
theorem over_abs (m : V) (f : V → V → ℝ) : |over F m f| ≤ over F m fun p r => |f p r| := by
  unfold over; refine (abs_sum_le_sum_abs _ _).trans (sum_le_sum fun p _ => (abs_sum_le_sum_abs _ _).trans (sum_le_sum fun r _ => ?_)); split_ifs
  · exact le_rfl
  · rw [abs_zero]
theorem tot_makes (W : Bool → Bool → Bool → ℝ) (A : Amount V) (m : V) :
    tot (makes F W A) m = over F m fun p r => ∑ a, ∑ b, A p a * A r b * W a b (F.sg p r) := by
  unfold tot makes over; rw [← sum_add_distrib]; refine sum_congr rfl fun p _ => ?_; rw [← sum_add_distrib]; refine sum_congr rfl fun r _ => ?_
  split_ifs
  · simp only [Fintype.sum_bool]; cases F.sg p r <;> simp <;> ring
  · ring
theorem net_makes (W : Bool → Bool → Bool → ℝ) (A : Amount V) (m : V) :
    net (makes F W A) m = over F m fun p r => ∑ a, ∑ b, (if xor (xor a b) (F.sg p r) then -1 else 1) * (A p a * A r b * W a b (F.sg p r)) := by
  unfold net makes over; rw [← sum_sub_distrib]; refine sum_congr rfl fun p _ => ?_; rw [← sum_sub_distrib]; refine sum_congr rfl fun r _ => ?_
  split_ifs
  · simp only [Fintype.sum_bool]; cases F.sg p r <;> simp <;> ring
  · ring
theorem tot_grow (W : Bool → Bool → Bool → ℝ) (h : ℕ → ℝ) (A : Amount V) (n : ℕ) (m : V) : tot (grow F W h A (n + 1)) m = tot (grow F W h A n) m + h n * tot (makes F W (grow F W h A n)) m := by
  unfold tot; show _ + h n * _ + (_ + h n * _) = _; ring
theorem net_grow (W : Bool → Bool → Bool → ℝ) (h : ℕ → ℝ) (A : Amount V) (n : ℕ) (m : V) : net (grow F W h A (n + 1)) m = net (grow F W h A n) m + h n * net (makes F W (grow F W h A n)) m := by
  unfold net; show _ + h n * _ - (_ + h n * _) = _; ring
theorem grow_nonneg (W : Bool → Bool → Bool → ℝ) (w0 : ∀ a b o, 0 ≤ W a b o) (h : ℕ → ℝ) (h0 : ∀ n, 0 ≤ h n) (A : Amount V) (A0 : ∀ m s, 0 ≤ A m s) : ∀ n m s, 0 ≤ grow F W h A n m s
  | 0, m, s => A0 m s
  | n + 1, m, s => by
    have ih := grow_nonneg W w0 h h0 A A0 n
    refine add_nonneg (ih m s) (mul_nonneg (h0 n) (sum_nonneg fun p _ => sum_nonneg fun r _ => ?_))
    split_ifs
    · refine sum_nonneg fun a _ => sum_nonneg fun b _ => ?_; split_ifs
      · exact mul_nonneg (mul_nonneg (ih p a) (ih r b)) (w0 _ _ _)
      · exact le_rfl
    · exact le_rfl
theorem net_le_tot (A : Amount V) (A0 : ∀ m s, 0 ≤ A m s) (m : V) : |net A m| ≤ tot A m := by
  unfold net tot; rw [abs_le]; constructor <;> linarith [A0 m false, A0 m true]
/-! ## 1. An order is favoured -/
/-- W reads the order only: w₀ for the order that gives +, w₁ for the other -/
def byOrder (w₀ w₁ : ℝ) : Bool → Bool → Bool → ℝ := fun _ _ o => if o then w₁ else w₀
theorem order_tot (w₀ w₁ : ℝ) (A : Amount V) (m : V) : tot (makes F (byOrder w₀ w₁) A) m = (w₀ + w₁) / 2 * over F m fun p r => tot A p * tot A r := by
  rw [tot_makes, ← over_mul]; refine over_mean F m _ _ fun p r o => ?_
  rw [F.anti p r o]; simp only [Fintype.sum_bool, byOrder, tot]; cases F.sg p r <;> simp <;> ring
theorem order_net (w₀ w₁ : ℝ) (A : Amount V) (m : V) : net (makes F (byOrder w₀ w₁) A) m = (w₀ - w₁) / 2 * over F m fun p r => net A p * net A r := by
  rw [net_makes, ← over_mul]; refine over_mean F m _ _ fun p r o => ?_
  rw [F.anti p r o]; simp only [Fintype.sum_bool, byOrder, net]; cases F.sg p r <;> simp <;> ring
/-- one step: if every lead is at most the part e, what is added leads by at most the part ρ e² -/
theorem step_bound {w₀ w₁ : ℝ} (p₀ : 0 < w₀) (p₁ : 0 < w₁) (A : Amount V) (e : ℝ) (e0 : 0 ≤ e) (b : ∀ m, |net A m| ≤ e * tot A m) (t : ∀ m, 0 ≤ tot A m) (m : V) :
    |net (makes F (byOrder w₀ w₁) A) m| ≤ |w₀ - w₁| / (w₀ + w₁) * e ^ 2 * tot (makes F (byOrder w₀ w₁) A) m := by
  rw [order_net, order_tot, abs_mul]
  have c : |over F m fun p r => net A p * net A r| ≤ e ^ 2 * over F m fun p r => tot A p * tot A r := by
    refine (over_abs F m _).trans ?_; rw [← over_mul]; refine over_le F m _ _ fun p r => ?_
    rw [abs_mul]; calc _ ≤ (e * tot A p) * (e * tot A r) := mul_le_mul (b p) (b r) (abs_nonneg _) (mul_nonneg e0 (t p))
      _ = _ := by ring
  have s : 0 < w₀ + w₁ := by linarith
  calc _ ≤ |(w₀ - w₁) / 2| * (e ^ 2 * over F m fun p r => tot A p * tot A r) := mul_le_mul_of_nonneg_left c (abs_nonneg _)
    _ = _ := by rw [abs_div, abs_two]; field_simp; ring
/-- if every lead is at most the part e from n₀ on, then in the end at most the part e (1 + ρ) / 2 -/
theorem smaller {w₀ w₁ : ℝ} (p₀ : 0 < w₀) (p₁ : 0 < w₁) (h : ℕ → ℝ) (h0 : ∀ n, 0 ≤ h n) (A : Amount V) (A0 : ∀ m s, 0 ≤ A m s)
    (big : ∀ m, Tendsto (fun n => tot (grow F (byOrder w₀ w₁) h A n) m) atTop atTop) (e : ℝ) (e0 : 0 < e) (e1 : e ≤ 1)
    (b : ∀ᶠ n in atTop, ∀ m, |net (grow F (byOrder w₀ w₁) h A n) m| ≤ e * tot (grow F (byOrder w₀ w₁) h A n) m) :
    ∀ᶠ n in atTop, ∀ m, |net (grow F (byOrder w₀ w₁) h A n) m| ≤ e * ((1 + |w₀ - w₁| / (w₀ + w₁)) / 2) * tot (grow F (byOrder w₀ w₁) h A n) m := by
  obtain ⟨N, hN⟩ := eventually_atTop.1 b
  set G := grow F (byOrder w₀ w₁) h A with hG
  set ρ := |w₀ - w₁| / (w₀ + w₁) with hρ
  have s : 0 < w₀ + w₁ := by linarith
  have ρ0 : 0 ≤ ρ := div_nonneg (abs_nonneg _) s.le
  have ρ1 : ρ < 1 := by rw [hρ, div_lt_one s, abs_lt]; constructor <;> linarith
  have w0 : ∀ a b o, 0 ≤ byOrder w₀ w₁ a b o := fun a b o => by unfold byOrder; split_ifs <;> linarith
  have T : ∀ n m, 0 ≤ tot (G n) m := fun n m => add_nonneg (grow_nonneg F _ w0 h h0 A A0 n m false) (grow_nonneg F _ w0 h h0 A A0 n m true)
  -- after N: the lead is at most what it was, plus the part ρ e² of what is added
  have add : ∀ k m, |net (G (N + k)) m| ≤ |net (G N) m| + ρ * e ^ 2 * (tot (G (N + k)) m - tot (G N) m) := by
    intro k m; induction k with
    | zero => simp
    | succ k ih =>
      have a := net_grow F (byOrder w₀ w₁) h A (N + k) m; have t := tot_grow F (byOrder w₀ w₁) h A (N + k) m
      rw [← hG] at a t; rw [show N + (k + 1) = N + k + 1 from rfl, a, t]
      have c := step_bound F p₀ p₁ (G (N + k)) e e0.le (hN (N + k) (Nat.le_add_right _ _)) (T _) m
      have d := abs_add (net (G (N + k)) m) (h (N + k) * net (makes F (byOrder w₀ w₁) (G (N + k))) m)
      rw [abs_mul, abs_of_nonneg (h0 _)] at d
      have c' := mul_le_mul_of_nonneg_left c (h0 (N + k)); rw [← hρ] at c'
      calc _ ≤ _ := d
        _ ≤ (|net (G N) m| + ρ * e ^ 2 * (tot (G (N + k)) m - tot (G N) m)) + h (N + k) * (ρ * e ^ 2 * tot (makes F (byOrder w₀ w₁) (G (N + k))) m) := add_le_add ih c'
        _ = _ := by ring
  have late : ∀ m, ∀ᶠ n in atTop, |net (G N) m| ≤ e * (1 - ρ) / 2 * tot (G n) m := by
    intro m; have q : 0 < e * (1 - ρ) / 2 := by have := mul_pos e0 (sub_pos.2 ρ1); linarith
    filter_upwards [(big m).eventually_ge_atTop (|net (G N) m| / (e * (1 - ρ) / 2))] with n hn
    rw [div_le_iff₀ q] at hn; linarith
  filter_upwards [eventually_all.2 late, eventually_ge_atTop N] with n hn nN m
  obtain ⟨k, rfl⟩ := Nat.exists_eq_add_of_le nN
  have x := add k m; have y := hn m; have z := T N m; have u := T (N + k) m
  have v : ρ * e ^ 2 ≤ ρ * e := mul_le_mul_of_nonneg_left (by nlinarith) ρ0
  have v0 : 0 ≤ ρ * e ^ 2 := by positivity
  nlinarith [mul_le_mul_of_nonneg_right v u, mul_nonneg v0 z]
/-- **1. A favoured order keeps no sign ahead.** Every finite frame, any start, any steps, however strongly one order is favoured, if only the other is not excluded: as every kind grows
without bound, the lead of a sign, as a share of its kind, goes to nothing. -/
theorem lead_dies {w₀ w₁ : ℝ} (p₀ : 0 < w₀) (p₁ : 0 < w₁) (h : ℕ → ℝ) (h0 : ∀ n, 0 ≤ h n) (A : Amount V) (A0 : ∀ m s, 0 ≤ A m s)
    (big : ∀ m, Tendsto (fun n => tot (grow F (byOrder w₀ w₁) h A n) m) atTop atTop) (m : V) :
    Tendsto (fun n => net (grow F (byOrder w₀ w₁) h A n) m / tot (grow F (byOrder w₀ w₁) h A n) m) atTop (𝓝 0) := by
  set σ := (1 + |w₀ - w₁| / (w₀ + w₁)) / 2 with hσ
  have s : 0 < w₀ + w₁ := by linarith
  have ρ0 : 0 ≤ |w₀ - w₁| / (w₀ + w₁) := div_nonneg (abs_nonneg _) s.le
  have ρ1 : |w₀ - w₁| / (w₀ + w₁) < 1 := by rw [div_lt_one s, abs_lt]; constructor <;> linarith
  have w0 : ∀ a b o, 0 ≤ byOrder w₀ w₁ a b o := fun a b o => by unfold byOrder; split_ifs <;> linarith
  have σ0 : 0 < σ := by rw [hσ]; linarith
  have σ1 : σ < 1 := by rw [hσ]; linarith
  have all : ∀ k : ℕ, ∀ᶠ n in atTop, ∀ m, |net (grow F (byOrder w₀ w₁) h A n) m| ≤ σ ^ k * tot (grow F (byOrder w₀ w₁) h A n) m := by
    intro k; induction k with
    | zero => exact Eventually.of_forall fun n m => by rw [pow_zero, one_mul]; exact net_le_tot _ (grow_nonneg F _ w0 h h0 A A0 n) m
    | succ k ih => rw [pow_succ]; exact smaller F p₀ p₁ h h0 A A0 big (σ ^ k) (pow_pos σ0 k) (pow_le_one₀ σ0.le σ1.le) ih
  rw [Metric.tendsto_atTop]; intro ε ε0
  obtain ⟨k, hk⟩ := exists_pow_lt_of_lt_one ε0 σ1
  obtain ⟨N, hN⟩ := eventually_atTop.1 ((all k).and ((big m).eventually_gt_atTop 0))
  refine ⟨N, fun n hn => ?_⟩
  obtain ⟨a, b⟩ := hN n hn
  rw [Real.dist_eq, sub_zero, abs_div, abs_of_pos b]
  exact lt_of_le_of_lt ((div_le_iff₀ b).2 (a m)) hk
/-! ## 2. The makers' signs are favoured -/
/-- W reads the signs of the two makers, the same for [u, v] and [v, u] -/
def byMakers (f : Bool → Bool → ℝ) : Bool → Bool → Bool → ℝ := fun a b _ => f a b
theorem makers_do_nothing (f : Bool → Bool → ℝ) (sy : ∀ a b, f a b = f b a) (h : ℕ → ℝ) (A : Amount V) (n : ℕ) (m : V) : net (grow F (byMakers f) h A n) m = net A m := by
  induction n with
  | zero => rfl
  | succ n ih =>
    have z : net (makes F (byMakers f) (grow F (byMakers f) h A n)) m = 0 := by
      rw [net_makes, over_mean F m _ (fun _ _ => 0) fun p r o => ?_]
      · unfold over; simp
      · rw [F.anti p r o]; simp only [Fintype.sum_bool, byMakers, sy true false]; cases F.sg p r <;> simp <;> ring
    rw [net_grow, ih, z, mul_zero, add_zero]
/-! ## 3. One order is never done -/
theorem one_order_only (w₀ : ℝ) (h : ℕ → ℝ) (A : Amount V) (plus : ∀ m, A m true = 0) (n : ℕ) (m : V) : net (grow F (byOrder w₀ 0) h A n) m = tot (grow F (byOrder w₀ 0) h A n) m := by
  induction n generalizing m with
  | zero => show A m false - A m true = A m false + A m true; rw [plus]; ring
  | succ n ih => rw [net_grow, tot_grow, ih, order_net, order_tot]; simp only [ih]; ring
/-! ## 4. The sign of what is made is favoured -/
/-- W reads the sign of what is made: v₀ if it is +, v₁ if it is − -/
def byMade (v₀ v₁ : ℝ) : Bool → Bool → Bool → ℝ := fun a b o => if xor (xor a b) o then v₁ else v₀
theorem made_net (v₀ v₁ : ℝ) (A : Amount V) (m : V) : (v₀ + v₁) * net (makes F (byMade v₀ v₁) A) m = (v₀ - v₁) * tot (makes F (byMade v₀ v₁) A) m := by
  have a : tot (makes F (byMade v₀ v₁) A) m = (v₀ + v₁) / 2 * over F m fun p r => tot A p * tot A r := by
    rw [tot_makes, ← over_mul]; refine over_mean F m _ _ fun p r o => ?_
    rw [F.anti p r o]; simp only [Fintype.sum_bool, byMade, tot]; cases F.sg p r <;> simp <;> ring
  have b : net (makes F (byMade v₀ v₁) A) m = (v₀ - v₁) / 2 * over F m fun p r => tot A p * tot A r := by
    rw [net_makes, ← over_mul]; refine over_mean F m _ _ fun p r o => ?_
    rw [F.anti p r o]; simp only [Fintype.sum_bool, byMade, tot]; cases F.sg p r <;> simp <;> ring
  rw [a, b]; ring
/-- **4.** Then the lead lasts: its share goes to (v₀ − v₁) / (v₀ + v₁), whatever it is at the start. -/
theorem favour_what_is_made (v₀ v₁ : ℝ) (s : v₀ + v₁ ≠ 0) (h : ℕ → ℝ) (A : Amount V) (m : V) (big : Tendsto (fun n => tot (grow F (byMade v₀ v₁) h A n) m) atTop atTop) :
    Tendsto (fun n => net (grow F (byMade v₀ v₁) h A n) m / tot (grow F (byMade v₀ v₁) h A n) m) atTop (𝓝 ((v₀ - v₁) / (v₀ + v₁))) := by
  set ε := (v₀ - v₁) / (v₀ + v₁) with hε
  have e : ∀ n, net (grow F (byMade v₀ v₁) h A n) m = ε * tot (grow F (byMade v₀ v₁) h A n) m + (net A m - ε * tot A m) := by
    intro n; induction n with
    | zero => show net A m = ε * tot A m + _; ring
    | succ n ih =>
      have k : net (makes F (byMade v₀ v₁) (grow F (byMade v₀ v₁) h A n)) m = ε * tot (makes F (byMade v₀ v₁) (grow F (byMade v₀ v₁) h A n)) m := by
        rw [hε, div_mul_eq_mul_div, eq_div_iff s, mul_comm]; exact made_net F v₀ v₁ _ m
      rw [net_grow, tot_grow, ih, k]; ring
  have l : Tendsto (fun n => ε + (net A m - ε * tot A m) / tot (grow F (byMade v₀ v₁) h A n) m) atTop (𝓝 (ε + 0)) := tendsto_const_nhds.add (big.const_div_atTop _)
  rw [add_zero] at l; refine l.congr' ?_
  filter_upwards [big.eventually_gt_atTop 0] with n hn
  rw [e n]; field_simp
end WhatKeepsALead
#print axioms WhatKeepsALead.lead_dies
#print axioms WhatKeepsALead.makers_do_nothing
#print axioms WhatKeepsALead.one_order_only
#print axioms WhatKeepsALead.favour_what_is_made
