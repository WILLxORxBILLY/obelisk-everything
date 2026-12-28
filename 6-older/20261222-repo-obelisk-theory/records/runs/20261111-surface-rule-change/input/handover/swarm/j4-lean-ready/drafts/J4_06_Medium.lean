/-
NOT COMPILED. Draft Lean text written by package j4-lean-ready (agent-written, 2026-11-11).
No `lake` or `lean` was run. Nothing here is adopted.

Layer 0. Imports: Mathlib only.

What it formalises (p04-medium Lemma 1, Cor. 1, Prop. 2 (mean), Prop. 4, Prop. 5 (i), (ii),
(iii) as corrected by p04/verify, (iv), Prop. 6; p10-work-and-stirring Theorem 1, Theorem 2,
Prop. 5 (threshold condition); p11 C3 (the 2x2 Fourier step's trace and determinant); all
confirmed by their checkers):
  the two-cast walk as a deterministic split of amounts on (strip index, heading);
  nothing lands outside the strip; the total is conserved; the two cast points together get
  exactly (1-a)^(d-1); the heading imbalance shrinks by (1-2a) per step; the heading totals are
  each conserved iff a = 0 or the split is even; for every convex φ with φ 0 = 0 the sum of φ
  over (cell, heading) never rises (smearing never raises work); removal factorises as
  e^{-γ d}; the cast-point confound of removal and smearing; the mean landing index.

NOT drafted (statable; heavy combinatorics or analysis): p04 Prop. 1 (run-count closed form),
Prop. 2 variance, Prop. 3 continuum Bessel density (modified Bessel I0, I1 needed); p10 Cor. 2.1
(needs Shannon entropy and a chain rule); the local-limit asymptotics (recalled, not proved).

Agent-added readings inherited: S6(b) (the two-cast walk; switching chance `a`; no switch before
the first step, the convention that reproduces the brief's 73/21/0.1 percent, p04) and S6(a)
(removal `e^{-γ}` per step); neither is adopted, neither is the owner's. Strips past the base
(p04 E5, the open "lands on nothing" case) are not treated: indices run over the whole strip.
-/
import Mathlib

namespace Obelisk.J4.Medium

open Finset

noncomputable section

/-- Amounts at strip index `k` (number of down steps so far): (heading down, heading across). -/
abbrev Amt := ℕ → ℝ × ℝ

/-- After the first step: share `pD` has moved down (index 1, heading down), share `pX` across
(index 0, heading across). -/
def init (pD pX : ℝ) : Amt := fun k => if k = 1 then (pD, 0) else if k = 0 then (0, pX) else (0, 0)

/-- ADDED candidate encoding (S6(b)), adopts nothing. One step: switch heading with chance `a`,
then move one cell. Down moves the index up by one; across keeps it.
Hypothesis: the medium smears without loss. Test: p04 H1 (two straight lines in d). -/
def step (a : ℝ) (u : Amt) : Amt := fun k =>
  ((if k = 0 then 0 else (1 - a) * (u (k - 1)).1 + a * (u (k - 1)).2),
   (1 - a) * (u k).2 + a * (u k).1)

/-- The state after `t + 1` steps. -/
def walk (a pD pX : ℝ) : ℕ → Amt
  | 0 => init pD pX
  | t + 1 => step a (walk a pD pX t)

/-- Total at an index. -/
def tot (u : Amt) (k : ℕ) : ℝ := (u k).1 + (u k).2

/-- **Lemma 1 (p04).** After `t + 1` steps nothing sits beyond index `t + 1`: every amount lands
inside the strip. -/
theorem walk_support (a pD pX : ℝ) (t k : ℕ) (hk : t + 1 < k) : walk a pD pX t k = (0, 0) := by
  -- induction on t; step at k reads u (k-1) and u k, both beyond the support
  sorry

/-- And nothing heads across at the far end, nothing heads down at index 0. -/
theorem walk_ends_zero (a pD pX : ℝ) (t : ℕ) :
    (walk a pD pX t 0).1 = 0 ∧ (walk a pD pX t (t + 1)).2 = 0 := by
  sorry

/-- **Prop. 5(i).** The total is conserved. -/
theorem walk_mass (a pD pX : ℝ) (t : ℕ) :
    ∑ k ∈ range (t + 2), tot (walk a pD pX t) k = pD + pX := by
  -- induction: the switch map has column sums 1, the move is a relabelling (sum_range_succ,
  -- the shift k ↦ k + 1 for the down part, walk_support for the boundary terms)
  sorry

/-- **Cor. 1.** The two cast points (index `t + 1` heading down, index 0 heading across) get
exactly `(pD + pX) (1 - a)^t` after `t + 1` steps, i.e. `(1 - a)^(d - 1)` at cast length `d`. -/
theorem cast_points (a pD pX : ℝ) (t : ℕ) :
    (walk a pD pX t (t + 1)).1 = pD * (1 - a) ^ t ∧ (walk a pD pX t 0).2 = pX * (1 - a) ^ t := by
  -- induction: the far-end down amount comes only from the far-end down amount, times (1 - a)
  -- (walk_ends_zero kills the across contribution); likewise index 0 across.
  sorry

/-- **Prop. 5(ii).** The heading imbalance shrinks by `1 - 2a` per step. -/
theorem imbalance (a pD pX : ℝ) (t : ℕ) :
    ∑ k ∈ range (t + 2), ((walk a pD pX t k).1 - (walk a pD pX t k).2) = (1 - 2 * a) ^ t * (pD - pX) := by
  -- the switch sends x - y to (1 - 2a)(x - y); the move does not change heading totals
  sorry

/-- **Prop. 5(iii), corrected (p04/verify).** The down total is the same after every step iff
`a = 0` or the split is even. -/
theorem heading_totals_conserved_iff (a pD pX : ℝ) :
    (∀ t, ∑ k ∈ range (t + 3), (walk a pD pX (t + 1) k).1 = ∑ k ∈ range (t + 2), (walk a pD pX t k).1)
      ↔ (a = 0 ∨ pD = pX) := by
  -- down total = (mass + imbalance)/2; equality at every t iff (1-2a)^{t+1}Δ = (1-2a)^t Δ for all
  -- t iff a Δ = 0 (take t = 0).
  sorry

/-- **p10 Theorem 1.** Smoothing by a doubly stochastic matrix never raises `Σ φ` for convex `φ`:
the "work" measures (free energy against an even background; amount above a per-cell barrier)
never rise under smearing. -/
theorem jensen_doubly_stochastic {n : Type*} [Fintype n] (S : n → n → ℝ) (hS : ∀ i j, 0 ≤ S i j)
    (hrow : ∀ i, ∑ j, S i j = 1) (hcol : ∀ j, ∑ i, S i j = 1) (φ : ℝ → ℝ)
    (hφ : ConvexOn ℝ Set.univ φ) (A : n → ℝ) :
    ∑ i, φ (∑ j, S i j * A j) ≤ ∑ j, φ (A j) := by
  -- ConvexOn.map_sum_le on each row (weights S i ·), then Finset.sum_comm and hcol
  sorry

/-- **p10 Theorem 2 / p04 Prop. 5(iv).** One step of the walk never raises `Σ φ` over
(cell, heading), for convex `φ` with `φ 0 = 0` and `0 ≤ a ≤ 1`. With `φ x = x²` this is "the sum of
squares never increases: smearing loses sharpness, never amount". -/
theorem step_convex_le (a : ℝ) (ha0 : 0 ≤ a) (ha1 : a ≤ 1) (φ : ℝ → ℝ)
    (hφ : ConvexOn ℝ Set.univ φ) (hφ0 : φ 0 = 0) (u : Amt) (T : ℕ) (hu : ∀ k, T < k → u k = (0, 0)) :
    ∑ k ∈ range (T + 2), (φ (step a u k).1 + φ (step a u k).2) ≤
      ∑ k ∈ range (T + 1), (φ (u k).1 + φ (u k).2) := by
  -- regroup by source index j ≤ T: its two outputs are (1-a)D_j + aX_j and aD_j + (1-a)X_j;
  -- convexity gives φ((1-a)x + a y) + φ(a x + (1-a) y) ≤ φ x + φ y; boundary terms are φ 0 = 0.
  sorry

/-- **Prop. 4.** Removal `q = e^{-γ}` per step, the same for both headings, multiplies every
arrival by `e^{-γ (t+1)}`: arrivals = removal factor × smearing law. -/
def walkRem (a q pD pX : ℝ) : ℕ → Amt
  | 0 => fun k => q • init pD pX k
  | t + 1 => fun k => q • step a (walkRem a q pD pX t) k

theorem walkRem_eq (a q pD pX : ℝ) (t k : ℕ) :
    walkRem a q pD pX t k = q ^ (t + 1) • walk a pD pX t k := by
  -- induction; step is linear in u
  sorry

/-- **Prop. 6 (the confound).** Smearing at `a` and removal at `γ* = -log(1-a)` give cast-point
arrivals in the fixed ratio `1/(1-a)` at every cast length `d ≥ 1`. -/
theorem confound (a : ℝ) (ha0 : 0 ≤ a) (ha1 : a < 1) (d : ℕ) (hd : 1 ≤ d) :
    (1 - a) ^ (d - 1) / Real.exp (-(-Real.log (1 - a)) * d) = 1 / (1 - a) := by
  -- exp(-γ* d) = (1-a)^d (Real.exp_log, Real.exp_nat_mul / rpow_natCast); (1-a)^(d-1)/(1-a)^d.
  sorry

/-- **Prop. 2 (mean).** The mean landing index after `d` steps is
`d/2 + (pD - 1/2)(1 - (1-2a)^d)/(2a)` (for `pD + pX = 1`, `0 < a`). Index counts down steps. -/
theorem mean_index (a pD : ℝ) (ha : 0 < a) (t : ℕ) :
    ∑ k ∈ range (t + 2), (k : ℝ) * tot (walk a pD (1 - pD) t) k =
      (t + 1 : ℝ) / 2 + (pD - 1 / 2) * (1 - (1 - 2 * a) ^ (t + 1)) / (2 * a) := by
  -- each step adds the down amount: mean(t+1) = mean(t) + (down total at t+1);
  -- down total = (1 + imbalance)/2 with imbalance (1-2a)^t (2pD - 1); geometric sum.
  sorry

/-- **p10 Prop. 5.** Against a per-cell barrier `b > 0`, a place at cast length `d` emitting `e`
delivers work iff some cell receives more than `b`. -/
theorem registers_iff (e b : ℝ) (P : ℕ → ℝ) (s : Finset ℕ) :
    (∃ k ∈ s, b < e * P k) ↔ 0 < ∑ k ∈ s, max (e * P k - b) 0 := by
  -- a sum of non-negative terms is positive iff one is (Finset.sum_pos_iff_of_nonneg)
  sorry

/-- **p11 C3 core.** The walk's one-step matrix in Fourier form, `[[z(1-a), z a], [a, 1-a]]`,
has trace `(1-a)(1+z)` and determinant `z(1-2a)`; its eigenvalues `μ = z^{1/2} ν` solve
`ν² - 2(1-a)cos(ξ/2) ν + (1-2a) = 0` (z = e^{-iξ}); the fade rate is `-log` of the larger `|ν|`. -/
theorem fourier_step_trace_det (a : ℝ) (z : ℂ) :
    (Matrix.trace !![z * (1 - a), z * a; (a : ℂ), 1 - a] = (1 - a) * (1 + z)) ∧
    (Matrix.det !![z * (1 - a), z * a; (a : ℂ), 1 - a] = z * (1 - 2 * a)) := by
  -- Matrix.trace_fin_two, Matrix.det_fin_two_of; ring
  sorry

end

end Obelisk.J4.Medium
