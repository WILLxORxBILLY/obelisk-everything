/-
NOT COMPILED. Draft Lean text written by package j4-lean-ready (agent-written, 2026-11-11).
No `lake` or `lean` was run. Nothing here is adopted.

Layer 1. Imports: `Obelisk.Interior` (for `Reach`, `reach_trans`) which brings `Obelisk.Geometry`
(`cone`, `apexPt`).

What it formalises:
  p11 C2c   under the right-angle cast and the approved domain (height < 1), no reading depends on
            the surface value at A; every other surface value is recovered from the readings
            (N ≥ 3); with the top row kept each surface height has exactly N readers
            (confirmed by p11/verify in exact rational arithmetic)
  p16 R12-b the causal diamond of two points of the solid cone lies in the cone (the geometric
            half; p16/verify: the "points are iid uniform in it" half holds only for a pair fixed
            in advance and is not drafted)
  p16 R12-c(ii) in 1+1 dimensions "later" is the product order of the two light-cone coordinates

Agent-added readings inherited: the lattice reading of the cast (p11: a place (i, j) reads the
average of the surface field at its two landing heights `N - i` and `j`; sharp arms, no medium);
`Interior.Reach` (ADDED, L07: "q lies in the 45 degree downward cone with apex p"); R12's reading of
"came before" as the causal order of the cone read as A's past light cone (S5, a reading). The
approved text used: `theory/CURRENT-POSITION.md` line 27, "The cell domain is height < 1"
[APPROVED], quoted correctly per p11/verify.
-/
import Obelisk.Interior

namespace Obelisk.J4.Readings

open Obelisk Obelisk.Interior

noncomputable section

/-! ## 1. The apex is read by no cell (p11 C2c) -/

/-- Lattice places of one direction in the approved domain: `(i, j)`, `i ≤ N`, `j < N`,
`i + j > N` (strictly outside). -/
def places (N : ℕ) : Finset (ℕ × ℕ) :=
  ((Finset.range (N + 1)) ×ˢ (Finset.range N)).filter (fun p => N < p.1 + p.2)

/-- ADDED candidate encoding, adopts nothing. The reading of place `(i, j)` under the sharp cast:
the sum of the surface field at the down landing height `N - i` and the across landing height `j`.
Hypothesis: S1 (the outside knows the inside only at the surface) with sharp arms. Test: p11
hypothesis 2 (change the field at A only; no reading moves). -/
def reading (Φ : ℕ → ℝ) (N : ℕ) (p : ℕ × ℕ) : ℝ := Φ (N - p.1) + Φ p.2

/-- No reading uses the value at A (height index N). -/
theorem apex_unread (N : ℕ) (Φ Ψ : ℕ → ℝ) (h : ∀ m, m ≠ N → Φ m = Ψ m) :
    ∀ p ∈ places N, reading Φ N p = reading Ψ N p := by
  -- p.2 < N, and N - p.1 < N because p.1 ≥ 1 (p.1 > N - p.2 ≥ 1); so both indices differ from N.
  sorry

/-- Every pair of heights `m₁ < m₂ < N` is read by one place: `(N - m₁, m₂)`. -/
theorem pair_read (Φ : ℕ → ℝ) (N m₁ m₂ : ℕ) (h12 : m₁ < m₂) (h2 : m₂ < N) :
    (N - m₁, m₂) ∈ places N ∧ reading Φ N (N - m₁, m₂) = Φ m₁ + Φ m₂ := by
  -- N - (N - m₁) = m₁ (Nat.sub_sub_self, m₁ ≤ N); (N - m₁) + m₂ > N ⟺ m₂ > m₁
  sorry

/-- Recovery: with three distinct heights below `N`, `2 Φ m₁ = S₁₂ + S₁₃ - S₂₃` where `S` are pair
readings (`pair_read`); so for `N ≥ 3` every surface value except A's is fixed by the readings
(p11 C2c; with the top row kept the apex is recovered too, rank N + 1). -/
theorem recover (Φ : ℕ → ℝ) (m₁ m₂ m₃ : ℕ) :
    2 * Φ m₁ = (Φ m₁ + Φ m₂) + (Φ m₁ + Φ m₃) - (Φ m₂ + Φ m₃) := by
  ring

/-- With the top row `j = N` kept (places at A's height), each surface height `m ≤ N` has exactly
`N` readers: `m` across readers `(i, m)`, `N - m < i ≤ N`, and `N - m` down readers `(N - m, j)`,
`m < j ≤ N` (no place is both: that would need cast length 0). -/
theorem readers_card (N m : ℕ) (hm : m ≤ N) :
    (((Finset.Ioc (N - m) N).image (fun i => (i, m))) ∪
      ((Finset.Ioc m N).image (fun j => (N - m, j)))).card = N := by
  -- the two images are disjoint ((i, m) = (N - m, j) forces i = N - m, outside Ioc (N - m) N);
  -- card_union_of_disjoint, card_image_of_injective, Nat.card_Ioc: m + (N - m) = N.
  sorry

/-! ## 2. Order-only test, the geometric half (p16 R12-b) -/

/-- **R12-b.** If `x` and `y` are in the solid cone and `x` before `z` before `y` (each in the
45 degree upward cone of the previous: `Reach x z`, `Reach z y`), then `z` is in the cone. So the
whole diamond of a related pair lies in the cone. -/
theorem diamond_in_cone {x y z : Point} (hx : x ∈ cone) (hy : y ∈ cone) (hxz : Reach x z)
    (hzy : Reach z y) : z ∈ cone := by
  -- y ∈ cone gives Reach y apexPt (‖y.1 - 0‖ ≤ 1 - y.2); reach_trans hzy gives Reach z apexPt,
  -- i.e. ‖z.1‖ ≤ 1 - z.2; z.2 ≥ x.2 ≥ 0 from hxz (norm ≥ 0); z.2 ≤ 1 from ‖z.1‖ ≥ 0.
  sorry

/-- **R12-c(ii).** In 1+1 dimensions, `t_y - t_x > |x_y - x_x|` iff both light-cone coordinates
`u = t + x`, `v = t - x` increase: the 1+1 diamond order is the 2-cube product order. -/
theorem lightcone_product (dt dx : ℝ) : |dx| < dt ↔ (0 < dt + dx ∧ 0 < dt - dx) := by
  -- abs_lt; linarith both ways
  sorry

end

end Obelisk.J4.Readings
