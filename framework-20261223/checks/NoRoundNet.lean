import Mathlib.Algebra.Order.BigOperators.Ring.Finset
import Mathlib.Data.Fintype.Card
import Mathlib.Data.Real.Basic
import Mathlib.Tactic
/-! # No net with finitely many kinds of links has a round cone. Lean 4.15.0, Mathlib. Agent-written, Dec 31, 2026. (CHAIN step 214)
Put a net that is alike in every place into a world with one time t and two directions of space x, y, in whatever way. Its links are then finitely many steps (t i, x i, y i). What can be further on than a place is
what is a sum of such steps. Let no step be faster than light: x² + y² ≤ t², t ≥ 0. The steps of light with whole numbers used here are (1 + n², 1 − n², 2n), n = 0, 1, 2, ...
1. `on_the_edge`: a step that goes along with a ray of light, and is not faster than light, is that ray. 2. `misses_light`: for every finite choice of steps there is a ray of light, with whole numbers, that no sum of
them reaches, not even with any weights 0 or more. So what is further on by the net is never the round cone. `more_space`: the same with any number of further directions of space. 3. `with_all_of_them`: with one more kind of link for each ray they are all reached; that is endlessly many. -/
open Finset
namespace NoRoundNet
/-- **1.** -/
theorem on_the_edge {t x y a b c : ℝ} (ray : a ^ 2 + b ^ 2 = c ^ 2) (slow : x ^ 2 + y ^ 2 ≤ t ^ 2) (along : t * c = x * a + y * b) : x * c = t * a ∧ y * c = t * b := by
  have e : (x * c - t * a) ^ 2 + (y * c - t * b) ^ 2 = c ^ 2 * (x ^ 2 + y ^ 2 - t ^ 2) := by
    have : (x * c - t * a) ^ 2 + (y * c - t * b) ^ 2 = c ^ 2 * (x ^ 2 + y ^ 2) - 2 * (t * c) * (x * a + y * b) + t ^ 2 * (a ^ 2 + b ^ 2) := by ring
    rw [this, ← along, ray]; ring
  have n : (x * c - t * a) ^ 2 + (y * c - t * b) ^ 2 ≤ 0 := by rw [e]; exact mul_nonpos_of_nonneg_of_nonpos (sq_nonneg c) (by linarith)
  have p := sq_nonneg (x * c - t * a); have q := sq_nonneg (y * c - t * b)
  have p0 : (x * c - t * a) ^ 2 = 0 := by linarith
  have q0 : (y * c - t * b) ^ 2 = 0 := by linarith
  exact ⟨by linarith [pow_eq_zero_iff (two_ne_zero) |>.1 p0], by linarith [pow_eq_zero_iff (two_ne_zero) |>.1 q0]⟩
/-- a step not faster than light and a ray never go apart -/
theorem never_apart {t x y a b c : ℝ} (hc : 0 < c) (ray : a ^ 2 + b ^ 2 = c ^ 2) (ht : 0 ≤ t) (slow : x ^ 2 + y ^ 2 ≤ t ^ 2) : 0 ≤ t * c - (x * a + y * b) := by
  have h : (x * a + y * b) ^ 2 ≤ (t * c) ^ 2 := by
    have : (x * a + y * b) ^ 2 + (x * b - y * a) ^ 2 = (x ^ 2 + y ^ 2) * (a ^ 2 + b ^ 2) := by ring
    rw [ray] at this; nlinarith [sq_nonneg (x * b - y * a), mul_le_mul_of_nonneg_right slow (sq_nonneg c)]
  linarith [abs_le_of_sq_le_sq' h (mul_nonneg ht hc.le) |>.2]
/-- **2. Some ray of light is missed.** -/
theorem misses_light {ι : Type*} [Fintype ι] (t x y : ι → ℝ) (ht : ∀ i, 0 ≤ t i) (slow : ∀ i, x i ^ 2 + y i ^ 2 ≤ t i ^ 2) :
    ∃ n : ℕ, ¬ ∃ w : ι → ℝ, (∀ i, 0 ≤ w i) ∧ ∑ i, w i * t i = 1 + (n : ℝ) ^ 2 ∧ ∑ i, w i * x i = 1 - (n : ℝ) ^ 2 ∧ ∑ i, w i * y i = 2 * n := by
  by_contra h; push_neg at h
  have key : ∀ n : ℕ, ∃ i, 0 < t i ∧ x i * (1 + (n : ℝ) ^ 2) = t i * (1 - (n : ℝ) ^ 2) := fun n => by
    obtain ⟨w, hw, e1, e2, e3⟩ := h n
    have c : (0 : ℝ) < 1 + (n : ℝ) ^ 2 := by positivity
    have ray : (1 - (n : ℝ) ^ 2) ^ 2 + (2 * (n : ℝ)) ^ 2 = (1 + (n : ℝ) ^ 2) ^ 2 := by ring
    -- all that is used goes along with the ray
    have z : ∑ i, w i * (t i * (1 + (n : ℝ) ^ 2) - (x i * (1 - (n : ℝ) ^ 2) + y i * (2 * n))) = 0 := by
      have : ∑ i, w i * (t i * (1 + (n : ℝ) ^ 2) - (x i * (1 - (n : ℝ) ^ 2) + y i * (2 * n))) = (∑ i, w i * t i) * (1 + (n : ℝ) ^ 2) - ((∑ i, w i * x i) * (1 - (n : ℝ) ^ 2) + (∑ i, w i * y i) * (2 * n)) := by
        rw [sum_mul, sum_mul, sum_mul, ← sum_add_distrib, ← sum_sub_distrib]; exact sum_congr rfl fun i _ => by ring
      rw [this, e1, e2, e3]; linarith [ray]
    have each := (sum_eq_zero_iff_of_nonneg fun i _ => mul_nonneg (hw i) (never_apart c ray (ht i) (slow i))).1 z
    obtain ⟨i, _, hi⟩ : ∃ i ∈ univ, 0 < w i * t i := by
      by_contra q; push_neg at q
      have := sum_nonpos q; rw [e1] at this; linarith
    have wi : 0 < w i := by
      rcases (hw i).lt_or_eq with g | g
      · exact g
      · rw [← g, zero_mul] at hi; exact absurd hi (lt_irrefl _)
    have ti : 0 < t i := (mul_pos_iff_of_pos_left wi).1 hi
    have a := (mul_eq_zero.1 (each i (mem_univ i))).resolve_left wi.ne'
    exact ⟨i, ti, (on_the_edge ray (slow i) (by linarith)).1⟩
  choose f hf using key
  obtain ⟨m, n, ne, e⟩ := Finite.exists_ne_map_eq_of_infinite f
  obtain ⟨ti, hm⟩ := hf m; obtain ⟨_, hn⟩ := hf n
  rw [← e] at hn
  -- one step can not be two rays
  have q : t (f m) * ((n : ℝ) ^ 2 - (m : ℝ) ^ 2) = 0 := by
    have a : x (f m) * (1 + (m : ℝ) ^ 2) * (1 + (n : ℝ) ^ 2) = x (f m) * (1 + (n : ℝ) ^ 2) * (1 + (m : ℝ) ^ 2) := by ring
    rw [hm, hn] at a; linarith
  have s : (n : ℝ) ^ 2 = (m : ℝ) ^ 2 := by linarith [(mul_eq_zero.1 q).resolve_left ti.ne']
  have : (n : ℝ) = m := by
    have := abs_eq_abs.2 (sq_eq_sq_iff_abs_eq_abs _ _ |>.1 s |> fun h => (abs_eq_abs.1 h)); rwa [abs_of_nonneg (by positivity), abs_of_nonneg (by positivity)] at this
  exact ne (by exact_mod_cast this.symm)
/-- **More directions of space, any number of them.** Look at x and y only: what is not faster than light stays so. So a ray in the plane of x and y is missed there too. -/
theorem more_space {ι K : Type*} [Fintype ι] [Fintype K] (t x y : ι → ℝ) (z : ι → K → ℝ) (ht : ∀ i, 0 ≤ t i) (slow : ∀ i, x i ^ 2 + y i ^ 2 + ∑ k, z i k ^ 2 ≤ t i ^ 2) :
    ∃ n : ℕ, ¬ ∃ w : ι → ℝ, (∀ i, 0 ≤ w i) ∧ ∑ i, w i * t i = 1 + (n : ℝ) ^ 2 ∧ ∑ i, w i * x i = 1 - (n : ℝ) ^ 2 ∧ ∑ i, w i * y i = 2 * n ∧ ∀ k, ∑ i, w i * z i k = 0 := by
  obtain ⟨n, h⟩ := misses_light t x y ht fun i => by have := sum_nonneg fun k (_ : k ∈ (univ : Finset K)) => sq_nonneg (z i k); linarith [slow i]
  exact ⟨n, fun ⟨w, a, b, c, d, _⟩ => h ⟨w, a, b, c, d⟩⟩
/-- **3.** One kind of link for each ray of light with whole numbers: then each such ray is a link. These are never faster than light. -/
theorem with_all_of_them (n : ℕ) : (1 - (n : ℤ) ^ 2) ^ 2 + (2 * n) ^ 2 = (1 + (n : ℤ) ^ 2) ^ 2 := by ring
end NoRoundNet
#print axioms NoRoundNet.on_the_edge
#print axioms NoRoundNet.misses_light
#print axioms NoRoundNet.with_all_of_them
#print axioms NoRoundNet.more_space
