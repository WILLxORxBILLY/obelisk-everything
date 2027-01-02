import Mathlib
/-! # What gives the measure? Lean 4.15.0, Mathlib v4.15.0. Agent-written, Dec 31, 2026. -/
open Finset
namespace Measure
section bodies
variable {V : Type*} [AddCommGroup V] [Module (ZMod 2) V] (B : V →ₗ[ZMod 2] V →ₗ[ZMod 2] ZMod 2)
/-- The turn of x by p: p is added if the two are other. -/
def turn (p x : V) : V := x + B p x • p
/-- **1. A body that is turned as one keeps its table:** who of its parts is other to whom. -/
theorem table_kept (self : ∀ p, B p p = 0) (sym : ∀ u v, B u v = B v u) (p x y : V) : B (turn B p x) (turn B p y) = B x y := by
  have two : ∀ c : ZMod 2, c + c = 0 := by decide
  unfold turn; simp only [map_add, map_smul, LinearMap.add_apply, LinearMap.smul_apply, smul_eq_mul, self p, mul_zero, add_zero]
  rw [sym x p, mul_comm (B p y) (B p x), add_assoc, two, add_zero]
/-- **2. If only one part is turned, the table can break:** it changes just when both parts are other to p. -/
theorem one_part (p x y : V) : B (turn B p x) y = B x y + B p x * B p y := by
  unfold turn; simp only [map_add, map_smul, LinearMap.add_apply, LinearMap.smul_apply, smul_eq_mul]
theorem to_other (sym : ∀ u v, B u v = B v u) (self : ∀ p, B p p = 0) (x y : V) (h : B x y = 1) : turn B (x + y) x = y := by
  have e : B (x + y) x = 1 := by rw [map_add, LinearMap.add_apply, self, sym y x, h, zero_add]
  have t : x + x = 0 := by rw [← two_smul (ZMod 2) x, show (2 : ZMod 2) = 0 from rfl, zero_smul]
  unfold turn; rw [e, one_smul, ← add_assoc, t, zero_add]
theorem stays (p x : V) (h : B p x = 0) : turn B p x = x := by unfold turn; rw [h, zero_smul, add_zero]
/-- **3. What every turn keeps is the same for all linked pairs.** w is any measure on bodies of two. If turns by anything keep it, then it has one value on all pairs that are other, as soon as something is other to both first parts. -/
theorem pairs_alike (sym : ∀ u v, B u v = B v u) (self : ∀ p, B p p = 0) (w : V → V → ℝ) (kept : ∀ p x y, w (turn B p x) (turn B p y) = w x y) (x y x' y' z : V) (h : B x y = 1) (h' : B x' y' = 1) (zx : B x z = 1) (zx' : B x' z = 1) : w x y = w x' y' := by
  -- step for the second part, the first stays
  have two : ∀ c : ZMod 2, c + c = 0 := by decide
  have side : ∀ u a b : V, B u a = 1 → B u b = 1 → w u a = w u b := by
    intro u a b ha hb
    have go : ∀ a b : V, B u a = 1 → B u b = 1 → B a b = 1 → w u a = w u b := by
      intro a b ha hb hab
      have k := kept (a + b) u a
      rw [to_other B sym self a b hab, stays B (a + b) u (by rw [map_add, LinearMap.add_apply, sym a u, sym b u, ha, hb]; exact two 1)] at k
      exact k.symm
    have bit : ∀ c : ZMod 2, c = 0 ∨ c = 1 := by decide
    rcases bit (B a b) with e | e
    · have m1 : B u (u + a) = 1 := by rw [map_add, self, ha, zero_add]
      have m2 : B a (u + a) = 1 := by rw [map_add, self, sym a u, ha, add_zero]
      have m3 : B (u + a) b = 1 := by rw [map_add, LinearMap.add_apply, hb, e, add_zero]
      rw [go a (u + a) ha m1 m2, go (u + a) b m1 hb m3]
    · exact go a b ha hb e
  -- step for the first part: over to something other to it
  have first : ∀ u v a b : V, B u a = 1 → B v b = 1 → B u v = 1 → w u a = w v b := by
    intro u v a b ha hb huv
    have k := kept (u + v) u v
    have swap : turn B (u + v) v = u := by rw [add_comm]; exact to_other B sym self v u (by rw [sym]; exact huv)
    rw [to_other B sym self u v huv, swap] at k
    rw [side u a v ha huv, ← k, side v u b (by rw [sym]; exact huv) hb]
  rw [first x z y x h (by rw [sym]; exact zx) zx, first x' z y' x h' (by rw [sym]; exact zx) zx']
end bodies
/-- **4. Space: only one measure passes through a cut.** If a cube has the measure of its 27 parts together, and nothing tells the parts apart, each part has a 27th. After n cuts: 1 / 27^n. That is the content. -/
theorem content_only (μ : ℕ → ℝ) (parts : ∀ n, μ n = 27 * μ (n + 1)) : ∀ n, μ n = μ 0 / 27 ^ n := by
  intro n; induction n with
  | zero => simp
  | succ n ih => have := parts n; rw [pow_succ, ← div_div, ← ih, this]; ring
/-- The plain count of cells does not pass: each cell counts one before and after. -/
theorem count_does_not : ¬ ∃ c : ℝ, c ≠ 0 ∧ c = 27 * c := by rintro ⟨c, h, e⟩; exact h (by linarith)
/-- **5. Ticks alone single out no measure for the news.** In each tick each wave goes round: (x, y) becomes (c x - s y, s x + c y). Every function of its acts is kept, so there are as many kept measures as one likes. -/
theorem ticks_keep_all (c s : ℝ) (h : c ^ 2 + s ^ 2 = 1) (f : ℝ → ℝ) (x y : ℝ) : f ((c * x - s * y) ^ 2 + (s * x + c * y) ^ 2) = f (x ^ 2 + y ^ 2) := by
  congr 1; linear_combination (x ^ 2 + y ^ 2) * h
/-- **6. A law that shrinks differences forgets its start.** Two starts, the same law and the same supply s: after n cuts they differ by r^n at most. -/
theorem forgets {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] (T : E →ₗ[ℝ] E) (r : ℝ) (hr : 0 ≤ r) (shrinks : ∀ v, ‖T v‖ ≤ r * ‖v‖) (s : E) (u v : ℕ → E) (hu : ∀ n, u (n + 1) = T (u n) + s) (hv : ∀ n, v (n + 1) = T (v n) + s) : ∀ n, ‖u n - v n‖ ≤ r ^ n * ‖u 0 - v 0‖ := by
  intro n; induction n with
  | zero => simp
  | succ n ih =>
    have e : u (n + 1) - v (n + 1) = T (u n - v n) := by rw [hu, hv, map_sub]; abel
    rw [e, pow_succ]; calc _ ≤ r * ‖u n - v n‖ := shrinks _
      _ ≤ r * (r ^ n * ‖u 0 - v 0‖) := mul_le_mul_of_nonneg_left ih hr
      _ = _ := by ring
/-- **7. When is the even measure right? When the law has one end and can not tell the things apart.** T is any law for measures on X. If only p stays in place, and T treats all things alike (moving the names first or last is the same, and any thing can be moved to any other), then p is even. -/
theorem even_if_alike {X : Type*} (T : (X → ℝ) → (X → ℝ)) (p : X → ℝ) (stay : T p = p) (one : ∀ q, T q = q → q = p) (G : Set (X → X)) (alike : ∀ g ∈ G, ∀ q : X → ℝ, T (q ∘ g) = T q ∘ g) (all : ∀ x y, ∃ g ∈ G, g x = y) : ∀ x y, p x = p y := by
  intro x y; obtain ⟨g, hg, e⟩ := all x y
  have h : p ∘ g = p := one _ (by rw [alike g hg, stay])
  have := congrFun h x; simp only [Function.comp_apply, e] at this; exact this.symm
/-- **8. The old short news falls by a power.** Each cut leaves r times as many new short waves as the one before, and makes all old ones three times as long. So what is j cuts old has 1 / r^j as many acts, spread over 1 / 27^j as many waves: (27 / r)^j for each wave. With the length 3^j that is the length to the power 3 + log₃(1 / r). -/
theorem falls_by_a_power (r : ℝ) (hr : 0 < r) (j : ℕ) : (27 / r) ^ j = ((3 : ℝ) ^ j) ^ (3 + Real.logb 3 (1 / r)) := by
  have h3 : (0 : ℝ) < 3 := by norm_num
  rw [← Real.rpow_natCast (3 : ℝ) j, ← Real.rpow_mul h3.le, mul_comm, Real.rpow_mul h3.le, Real.rpow_add h3, Real.rpow_logb h3 (by norm_num) (by positivity), Real.rpow_natCast]
  congr 1; rw [show (3 : ℝ) = ((3 : ℕ) : ℝ) by norm_num, Real.rpow_natCast]; norm_num; ring
end Measure
#print axioms Measure.table_kept
#print axioms Measure.one_part
#print axioms Measure.pairs_alike
#print axioms Measure.content_only
#print axioms Measure.count_does_not
#print axioms Measure.ticks_keep_all
#print axioms Measure.forgets
#print axioms Measure.even_if_alike
#print axioms Measure.falls_by_a_power
