import Mathlib.Algebra.BigOperators.Ring
import Mathlib.Algebra.Order.BigOperators.Ring.Finset
import Mathlib.Data.Real.Basic
import Mathlib.Tactic
/-! # How fast a place beats is a name. Lean 4.15.0, Mathlib. Agent-written, Jan 2, 2027. (CHAIN step 674)
Places x, and h x what there is at x in all, things and light and lengths. If the place beats N x times as fast, N x times as much is there (step 518).
1. `no_pay`     if what there is in all does not change with the beats, whatever they are, then at each place the sum is nothing: h x = 0.
2. `bends_down` if instead the beats are paid by what the things do, the least cost is the least of sums that are straight in N, and bends down. So a difference of beats is never held back by it.
Lengths: w x is how much links at x are longer, u x how much its beat is faster. c x y is what the link between x and y counts, and (lap f) x = sum of c x y (f x - f y). What space has is, to second order and but for one number k: sum over links of 2 (dw)² + 4 du dw (step 362, Regge and Einstein).
3. `sources`    1 for that: k lap w = rho, mass by mass. Lengths are spread by mass as a charge spreads light (step 522).
4. `rests`, `follow`  and lengths rest just if lap (w + u) = 0. With no difference at the border, u = - w: clocks are slow by just as much as lengths are longer. That is what light needs to fall twice (step 518). -/
open Finset
namespace BeatIsAName
variable {P : Type*} [Fintype P]
theorem no_pay [DecidableEq P] (h : P → ℝ) (same : ∀ N N' : P → ℝ, ∑ x, N x * h x = ∑ x, N' x * h x) (x : P) : h x = 0 := by
  have := same (Pi.single x 1) 0
  simpa [Pi.single_apply, ite_mul] using this
theorem bends_down {State : Type*} (e : State → P → ℝ) (g : (P → ℝ) → ℝ) (least : ∀ N, (∃ v, g N = ∑ x, N x * e v x) ∧ ∀ v, g N ≤ ∑ x, N x * e v x) (N d : P → ℝ) : g (N + d) + g (N - d) ≤ 2 * g N := by
  obtain ⟨v, hv⟩ := (least N).1
  have a := (least (N + d)).2 v
  have b := (least (N - d)).2 v
  have s : ∑ x, (N + d) x * e v x + ∑ x, (N - d) x * e v x = 2 * ∑ x, N x * e v x := by
    rw [← sum_add_distrib, mul_sum]; exact sum_congr rfl fun x _ => by simp only [Pi.add_apply, Pi.sub_apply]; ring
  rw [hv]; linarith
def lap (c : P → P → ℝ) (f : P → ℝ) (x : P) : ℝ := ∑ y, c x y * (f x - f y)
/-- by parts -/
theorem parts (c : P → P → ℝ) (sym : ∀ x y, c x y = c y x) (f g : P → ℝ) : ∑ x, g x * lap c f x = (∑ x, ∑ y, c x y * (f x - f y) * (g x - g y)) / 2 := by
  have a : ∑ x, g x * lap c f x = ∑ x, ∑ y, c x y * (f x - f y) * g x := by
    refine sum_congr rfl fun x _ => ?_
    rw [lap, mul_sum]; exact sum_congr rfl fun y _ => by ring
  have b : ∑ x, ∑ y, c x y * (f x - f y) * g x = -∑ x, ∑ y, c x y * (f x - f y) * g y := by
    rw [sum_comm, ← sum_neg_distrib]
    refine sum_congr rfl fun x _ => ?_
    rw [← sum_neg_distrib]; exact sum_congr rfl fun y _ => by rw [sym y x]; ring
  have d : ∑ x, ∑ y, c x y * (f x - f y) * (g x - g y) = ∑ x, ∑ y, c x y * (f x - f y) * g x - ∑ x, ∑ y, c x y * (f x - f y) * g y := by
    rw [← sum_sub_distrib]; refine sum_congr rfl fun x _ => ?_
    rw [← sum_sub_distrib]; exact sum_congr rfl fun y _ => by ring
  rw [a, d]; linarith
/-- the sum for all: masses rho at their beats, less what space has -/
noncomputable def all (c : P → P → ℝ) (k : ℝ) (rho u w : P → ℝ) : ℝ := ∑ x, (1 + u x) * rho x - k / 4 * ((∑ x, ∑ y, c x y * (w x - w y) * (w x - w y)) / 2 * 2 + (∑ x, ∑ y, c x y * (w x - w y) * (u x - u y)) / 2 * 4)
theorem sources [DecidableEq P] (c : P → P → ℝ) (sym : ∀ x y, c x y = c y x) (k : ℝ) (rho w : P → ℝ) (name : ∀ u u' : P → ℝ, all c k rho u w = all c k rho u' w) (x : P) : k * lap c w x = rho x := by
  have h : ∀ u : P → ℝ, all c k rho u w = ∑ x, rho x - k / 2 * ∑ x, w x * lap c w x + ∑ x, u x * (rho x - k * lap c w x) := fun u => by
    have e : ∑ x, u x * (rho x - k * lap c w x) = ∑ x, u x * rho x - k * ∑ x, u x * lap c w x := by
      rw [mul_sum, ← sum_sub_distrib]; exact sum_congr rfl fun x _ => by ring
    have f : ∑ x, (1 + u x) * rho x = ∑ x, rho x + ∑ x, u x * rho x := by rw [← sum_add_distrib]; exact sum_congr rfl fun x _ => by ring
    rw [all, ← parts c sym w w, ← parts c sym w u, e, f]; ring
  have z := no_pay (fun x => rho x - k * lap c w x) (fun N N' => by have := name N N'; rw [h, h] at this; linarith) x
  simp only at z; linarith
theorem lap_add (c : P → P → ℝ) (f g : P → ℝ) (x : P) : lap c (fun y => f y + g y) x = lap c f x + lap c g x := by
  unfold lap; rw [← sum_add_distrib]; exact sum_congr rfl fun y _ => by ring
/-- change the lengths by d: the first order is - k times the sum of d x lap (u + w) x. So lengths rest just if lap (u + w) = 0 -/
theorem rests (c : P → P → ℝ) (sym : ∀ x y, c x y = c y x) (k : ℝ) (rho u w d : P → ℝ) : all c k rho u (fun x => w x + d x) = all c k rho u w - k * ∑ x, d x * lap c (fun y => u y + w y) x - k / 2 * ∑ x, d x * lap c d x := by
  have a : ∀ u' w' : P → ℝ, all c k rho u' w' = ∑ x, (1 + u' x) * rho x - k / 2 * ∑ x, w' x * lap c w' x - k * ∑ x, u' x * lap c w' x := fun u' w' => by
    rw [all, ← parts c sym w' w', ← parts c sym w' u']; ring
  have swap : ∀ f g : P → ℝ, ∑ x, g x * lap c f x = ∑ x, f x * lap c g x := fun f g => by
    rw [parts c sym, parts c sym]; congr 1; exact sum_congr rfl fun x _ => sum_congr rfl fun y _ => by ring
  have e1 : ∑ x, (w x + d x) * lap c (fun y => w y + d y) x = ∑ x, w x * lap c w x + 2 * ∑ x, d x * lap c w x + ∑ x, d x * lap c d x := by
    have := swap d w
    have h : ∑ x, (w x + d x) * lap c (fun y => w y + d y) x = ∑ x, w x * lap c w x + ∑ x, w x * lap c d x + ∑ x, d x * lap c w x + ∑ x, d x * lap c d x := by
      rw [← sum_add_distrib, ← sum_add_distrib, ← sum_add_distrib]; exact sum_congr rfl fun x _ => by rw [lap_add]; ring
    rw [h, this]; ring
  have e2 : ∑ x, u x * lap c (fun y => w y + d y) x = ∑ x, u x * lap c w x + ∑ x, d x * lap c u x := by
    rw [← swap d u, ← sum_add_distrib]; exact sum_congr rfl fun x _ => by rw [lap_add]; ring
  have e3 : ∑ x, d x * lap c (fun y => u y + w y) x = ∑ x, d x * lap c u x + ∑ x, d x * lap c w x := by
    rw [← sum_add_distrib]; exact sum_congr rfl fun x _ => by rw [lap_add]; ring
  rw [a, a, e1, e2, e3]; ring
theorem follow (c : P → P → ℝ) (pos : ∀ x y, 0 ≤ c x y) (sym : ∀ x y, c x y = c y x) (edge : P → Prop) [DecidablePred edge] (u w : P → ℝ) (flat : ∀ x, edge x → u x + w x = 0) (rest : ∀ x, ¬ edge x → lap c (fun y => u y + w y) x = 0)
    (reach : ∀ f : P → ℝ, (∀ x y, c x y * (f x - f y) ^ 2 = 0) → (∀ x, edge x → f x = 0) → ∀ x, f x = 0) (x : P) : u x = -w x := by
  have z : ∑ x, (u x + w x) * lap c (fun y => u y + w y) x = 0 := sum_eq_zero fun x _ => by
    by_cases e : edge x
    · rw [flat x e, zero_mul]
    · rw [rest x e, mul_zero]
  rw [parts c sym] at z
  have n : ∀ x, 0 ≤ ∑ y, c x y * ((u x + w x) - (u y + w y)) * ((u x + w x) - (u y + w y)) := fun x => sum_nonneg fun y _ => by rw [mul_assoc]; exact mul_nonneg (pos x y) (mul_self_nonneg _)
  have all0 := (sum_eq_zero_iff_of_nonneg fun x _ => n x).1 (by linarith : ∑ x, ∑ y, c x y * ((u x + w x) - (u y + w y)) * ((u x + w x) - (u y + w y)) = 0)
  have each : ∀ x y, c x y * ((u x + w x) - (u y + w y)) ^ 2 = 0 := fun x y => by
    have := (sum_eq_zero_iff_of_nonneg fun y _ => by rw [mul_assoc]; exact mul_nonneg (pos x y) (mul_self_nonneg _)).1 (all0 x (mem_univ x)) y (mem_univ y)
    rw [sq, ← mul_assoc]; exact this
  linarith [reach (fun x => u x + w x) each flat x]
end BeatIsAName
#print axioms BeatIsAName.no_pay
#print axioms BeatIsAName.bends_down
#print axioms BeatIsAName.sources
#print axioms BeatIsAName.rests
#print axioms BeatIsAName.follow
