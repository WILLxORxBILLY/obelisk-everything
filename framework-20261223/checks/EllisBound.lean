import Mathlib
/-! # Does a bound body weigh less than its parts? Lean 4.15.0, Mathlib v4.15.0. Agent-written, Dec 30, 2026. -/
open Finset
namespace Bound
/-! ## Taking turns does not do it -/
section turns
variable {V ι : Type*} [AddCommGroup V] [Module (ZMod 2) V] [DecidableEq ι] (B : V →ₗ[ZMod 2] V →ₗ[ZMod 2] ZMod 2)
/-- the thing i turns the thing j, if they are other -/
def act (s : ι → V) (a : ι × ι) : ι → V := if B (s a.1) (s a.2) = 1 then Function.update s a.2 (s a.2 + s a.1) else s
/-- **1. No act changes what a thing weighs, and so no order of acts does.** Whether the parts act at once or take turns, each weighs what it did. -/
theorem any_order (w : V → ℝ) (kept : ∀ x y, B x y = 1 → w (y + x) = w y) (acts : List (ι × ι)) (s : ι → V) (i : ι) : w (acts.foldl (act B) s i) = w (s i) := by
  induction acts generalizing s with
  | nil => rfl
  | cons a l ih =>
    rw [List.foldl_cons, ih]; unfold act; split_ifs with o
    · by_cases h : i = a.2
      · subst h; rw [Function.update_same, kept _ _ o]
      · rw [Function.update_noteq h]
    · rfl
end turns
/-! ## Shorter lines do -/
variable {P : Type*} [Fintype P]
/-- What all holds, by a clock far away. m p = the count of lines at the place p. Each line there is shorter by the part F p, so it counts 1 - F p. The lengths hold ½ F A F (`Ratio.one_square`, with lengths that follow). A = the net: how the F of the places are tied. -/
noncomputable def holds (A : P → P → ℝ) (m F : P → ℝ) : ℝ := ∑ p, m p * (1 - F p) + 1 / 2 * ∑ p, ∑ q, F p * A p q * F q
/-- the rule at rest: at each place, A F = m -/
def Rest (A : P → P → ℝ) (m F : P → ℝ) : Prop := ∀ p, ∑ q, A p q * F q = m p
theorem flip (A : P → P → ℝ) (sym : ∀ p q, A p q = A q p) (F G : P → ℝ) : ∑ p, ∑ q, F p * A p q * G q = ∑ p, ∑ q, G p * A p q * F q := by
  rw [sum_comm]; exact sum_congr rfl fun q _ => sum_congr rfl fun p _ => by rw [sym p q]; ring
theorem pull_in (A : P → P → ℝ) (m F G : P → ℝ) (rest : Rest A m F) : ∑ p, ∑ q, G p * A p q * F q = ∑ p, m p * G p := by
  refine sum_congr rfl fun p _ => ?_
  rw [← rest p, sum_mul]; exact sum_congr rfl fun q _ => by ring
/-- **2. That is the rest:** any other F costs ½ u A u more, if u is how it differs. -/
theorem is_rest (A : P → P → ℝ) (sym : ∀ p q, A p q = A q p) (m F u : P → ℝ) (rest : Rest A m F) : holds A m (fun p => F p + u p) = holds A m F + 1 / 2 * ∑ p, ∑ q, u p * A p q * u q := by
  have a := pull_in A m F u rest; have b := flip A sym F u
  have e : ∑ p, ∑ q, (F p + u p) * A p q * (F q + u q) = ∑ p, ∑ q, F p * A p q * F q + ∑ p, ∑ q, F p * A p q * u q + ∑ p, ∑ q, u p * A p q * F q + ∑ p, ∑ q, u p * A p q * u q := by
    simp only [← sum_add_distrib]; exact sum_congr rfl fun p _ => sum_congr rfl fun q _ => by ring
  have c : ∑ p, m p * (1 - (F p + u p)) = ∑ p, m p * (1 - F p) - ∑ p, m p * u p := by rw [← sum_sub_distrib]; exact sum_congr rfl fun p _ => by ring
  unfold holds; rw [e, c, b, a]; ring
/-- **3. A body holds less than its lines alone:** less by half of the sum of m F. -/
theorem less (A : P → P → ℝ) (m F : P → ℝ) (rest : Rest A m F) : holds A m F = ∑ p, m p - 1 / 2 * ∑ p, m p * F p := by
  have a := pull_in A m F F rest
  have c : ∑ p, m p * (1 - F p) = ∑ p, m p - ∑ p, m p * F p := by rw [← sum_sub_distrib]; exact sum_congr rfl fun p _ => by ring
  unfold holds; rw [a, c]; ring
/-- **4. Two bodies together hold less than each by itself:** less by the sum of m₁ F₂, what the lines of the one lose by the nearness of the other. -/
theorem together (A : P → P → ℝ) (sym : ∀ p q, A p q = A q p) (m n F G : P → ℝ) (hF : Rest A m F) (hG : Rest A n G) :
    holds A (fun p => m p + n p) (fun p => F p + G p) = holds A m F + holds A n G - ∑ p, m p * G p := by
  have r : Rest A (fun p => m p + n p) (fun p => F p + G p) := by
    intro p; simp only [mul_add, sum_add_distrib]; rw [hF p, hG p]
  have s : ∑ p, n p * F p = ∑ p, m p * G p := by rw [← pull_in A n G F hG, ← pull_in A m F G hF, flip A sym F G]
  rw [less A _ _ r, less A m F hF, less A n G hG]
  have e : ∑ p, (m p + n p) * (F p + G p) = ∑ p, m p * F p + ∑ p, m p * G p + ∑ p, n p * F p + ∑ p, n p * G p := by
    simp only [← sum_add_distrib]; exact sum_congr rfl fun p _ => by ring
  rw [e, s, sum_add_distrib]; ring
/-- **5. What is missing has left.** All together keeps its amount. If the parts become a body and something goes away, the body weighs less by just that. -/
theorem has_left (parts body away : ℝ) (kept : parts = body + away) : parts - body = away := by linarith
end Bound
#print axioms Bound.any_order
#print axioms Bound.is_rest
#print axioms Bound.less
#print axioms Bound.together
