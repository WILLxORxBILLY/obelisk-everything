/-
NOT COMPILED. Draft Lean text written by package j4-lean-ready (agent-written, 2026-11-11).
No `lake` or `lean` was run. Nothing here is adopted.

Layer 0. Imports: Mathlib only. An optional bridge to the repository's slice grid
(`LinkedPlaces.SliceIx`, `PlaceLattice.lean`) is noted at the end; that module is untracked
(uncommitted work of session e13cf057, p17 X4), so the bridge is not written as code.

What it formalises (p03-wave-energy, confirmed or corrected by p03/verify; p17 P-S4 corrected by
p17/verify):
  S4.4(a)  the lattice rule  φ(i+1,j+1) - φ(i+1,j) - φ(i,j+1) + φ(i,j) = 0  holds everywhere iff
           φ(i,j) = F(i) + G(j)
  S4.4(b)  every F(r) + G(h) sampled on the lattice satisfies the rule exactly
  S4.4(c)  the mirror form, CORRECTED: it needs the field to satisfy the rule on both sides of
           the surface (p03/verify; under S1 the inside field is a different field)
  S4.4(d)  the one-sided strip form (value plus transverse differences along the strip): the
           value at a place is fixed by surface data on its whole strip, not by its two cast
           points alone (p17/verify correction)
  S4.4(e)  the leapfrog relabelling
  S4.2     continuum: φ_rh = 0 on the plane gives the rectangle rule (hence d'Alembert)
  S4.6     the mirror map (r, h) ↦ (1 - h, 1 - r)
  S4.5     corrected: a non-degenerate form cannot confine causal vectors to the meridian (the
           confinement comes from the law having no θ-derivative)
  F2       G(Rv) = η(v): the energy form and the emission form differ by a 45 degree turn
  F5       the lattice telegraph eigenvalue relation; (1 - a)² > 1 - 2a

Agent-added readings inherited: W1's two arms read as the two null directions of
η(v) = 2 v_r v_h (p03's choice, not the owner's); the law φ_rh = 0 (a second, separate choice
that no ruling makes). The lattice is the cone-aligned slice grid (surface i + j = N).
-/
import Mathlib

namespace Obelisk.J4.LatticeWave

open Finset

noncomputable section

/-! ## 1. The lattice rule (S4.4) -/

/-- ADDED candidate encoding, adopts nothing. The right-angle rule on the lattice. Hypothesis:
the cast is a field law (φ_rh = 0). Test: p03 H-S4a (mixed second difference at noise level). -/
def Rule (φ : ℤ → ℤ → ℝ) : Prop :=
  ∀ i j : ℤ, φ (i + 1) (j + 1) - φ (i + 1) j - φ i (j + 1) + φ i j = 0

/-- **S4.4(b).** Every separated field satisfies the rule exactly (no discretisation error). -/
theorem rule_of_sep (F G : ℤ → ℝ) : Rule (fun i j => F i + G j) := by
  intro i j; ring

/-- **S4.4(a).** The rule holds everywhere iff the field is separated. -/
theorem rule_iff (φ : ℤ → ℤ → ℝ) : Rule φ ↔ ∃ F G : ℤ → ℝ, ∀ i j, φ i j = F i + G j := by
  -- (←) rule_of_sep.
  -- (→) Δ(i,j) := φ i (j+1) - φ i j satisfies Δ(i+1,j) = Δ(i,j) (the rule), so Δ(i,j) = Δ(0,j)
  -- for all i (Int.induction_on i). Then φ i j - φ i 0 = φ 0 j - φ 0 0 by Int.induction_on j
  -- (summing Δ). Take F i := φ i 0, G j := φ 0 j - φ 0 0.
  sorry

/-- **S4.4(c), corrected.** For a field separated on the whole lattice (both sides of the surface
`i + j = N`), with `p = (i,j)`, its down landing `(i, N-i)`, its across landing `(N-j, j)` and its
mirror `(N-j, N-i)`:  φ(p) + φ(p*) = φ(p_dn) + φ(p_ac). Without the inside extension the left side
is not defined by the outside field (p03/verify: 300 of 325 mirrors uncovered at N = 24). -/
theorem mirror_form (F G : ℤ → ℝ) (N i j : ℤ) :
    (F i + G j) + (F (N - j) + G (N - i)) = (F i + G (N - i)) + (F (N - j) + G j) := by
  ring

/-- **S4.4(d).** One-sided strip form: for `j ≥ N - i`,
`φ(i,j) = φ(i, N-i) + Σ_{m = N-i}^{j-1} [φ(N-m, m+1) - φ(N-m, m)]`, using only the strip's
points on the diagonals `i + j = N` and `N + 1`. -/
theorem strip_form (F G : ℤ → ℝ) (N i j : ℤ) (hij : N - i ≤ j) :
    F i + G j = (F i + G (N - i)) +
      ∑ m ∈ Finset.Ico (N - i) j, ((F (N - m) + G (m + 1)) - (F (N - m) + G m)) := by
  -- each summand is G (m+1) - G m; telescoping over Ico (N - i) j gives G j - G (N - i)
  -- (Finset.sum_Ico_eq_sum_range + Finset.sum_range_sub, or induction on j from N - i).
  sorry

/-- **S4.4(e).** Leapfrog relabelling: with `n = i + j`, `k = j - i`, the four stencil points are
`(n+2,k)`, `(n+1,k+1)`, `(n+1,k-1)`, `(n,k)`; the rule is ψ(n+2,k) = ψ(n+1,k+1) + ψ(n+1,k-1) -
ψ(n,k) (Courant number 1). By construction. -/
theorem leapfrog (φ : ℤ → ℤ → ℝ) (i j : ℤ) :
    (φ (i + 1) (j + 1) - φ (i + 1) j - φ i (j + 1) + φ i j = 0) ↔
      φ (i + 1) (j + 1) = φ i (j + 1) + φ (i + 1) j - φ i j := by
  constructor <;> intro h <;> linarith

/-! ## 2. Continuum (S4.2, S4.6) -/

/-- **S4.2 core.** If `∂_r ∂_h φ = 0` on the plane (φ twice continuously differentiable), the
rectangle rule holds: φ(r,h) - φ(r,h') - φ(r',h) + φ(r',h') = 0. With `(r', h') = p*` and the two
other corners the cast points this is the continuum mirror form; written in τ = r + h - 1,
ξ = h - r it is d'Alembert's formula (value at a place = half the sum of the surface values at the
two cast points plus half the integral of the transverse rate over the strip). -/
theorem rectangle_rule (φ : ℝ × ℝ → ℝ) (hφ : ContDiff ℝ 2 φ)
    (hmix : ∀ x : ℝ × ℝ, fderiv ℝ (fun y => fderiv ℝ φ y (0, 1)) x (1, 0) = 0)
    (r r' h h' : ℝ) : φ (r, h) - φ (r, h') - φ (r', h) + φ (r', h') = 0 := by
  -- g(r) := φ(r,h) - φ(r,h'). By FTC in h, g(r) = ∫_{h'}^{h} ∂_hφ(r,s) ds; ∂_r ∂_h φ = 0 makes
  -- ∂_hφ(r,s) independent of r (is_const_of_deriv_eq_zero), so g(r) = g(r').
  sorry

/-- The mirror map `(r, h) ↦ (1 - h, 1 - r)`. -/
def mirror (x : ℝ × ℝ) : ℝ × ℝ := (1 - x.2, 1 - x.1)

theorem mirror_invol (x : ℝ × ℝ) : mirror (mirror x) = x := by
  simp [mirror]

/-- **S4.6.** It maps the law region `{r ≤ 1, h ≤ 1, r + h ≥ 1}` (in the quadrant `r, h ≥ 0`)
one-to-one onto A's meridian section `{r ≥ 0, h ≥ 0, r + h ≤ 1}`. -/
theorem mirror_lawReg (x : ℝ × ℝ) :
    (0 ≤ x.1 ∧ x.1 ≤ 1 ∧ 0 ≤ x.2 ∧ x.2 ≤ 1 ∧ 1 ≤ x.1 + x.2) ↔
      (0 ≤ (mirror x).1 ∧ 0 ≤ (mirror x).2 ∧ (mirror x).1 + (mirror x).2 ≤ 1 ∧
        (mirror x).1 ≤ 1 ∧ (mirror x).2 ≤ 1) := by
  simp only [mirror]; constructor <;> intro h <;> refine ⟨?_, ?_, ?_, ?_, ?_⟩ <;> linarith [h.1, h.2.1]

/-- Its differential `(v_r, v_h) ↦ (-v_h, -v_r)` preserves η(v) = 2 v_r v_h and reverses the
future quadrant `v_r, v_h ≥ 0`. -/
theorem mirror_eta (v : ℝ × ℝ) : 2 * (-v.2) * (-v.1) = 2 * v.1 * v.2 := by ring

/-! ## 3. S4.5 corrected, F2, F5 -/

/-- **S4.5 (the no-go).** For any continuous form `Q` on ℝ³ with a time-like vector (`Q v₀ > 0`)
there is a time-like vector with a non-zero θ-component: the time-like set is open. So causal
cones of a non-degenerate Lorentz form are never confined to a meridian plane; under S3 the
confinement must come from the field law (no θ-derivative), as p03/verify corrects. -/
theorem timelike_leaves_meridian (Q : (Fin 3 → ℝ) → ℝ) (hQ : Continuous Q) (v₀ : Fin 3 → ℝ)
    (h₀ : 0 < Q v₀) : ∃ v : Fin 3 → ℝ, 0 < Q v ∧ v 2 ≠ 0 := by
  -- {v | 0 < Q v} is open and contains v₀; perturb v₀ by ε in coordinate 2 (if v₀ 2 = 0).
  sorry

/-- **F2.** With the 45 degree turn `R(a, b) = ((a - b)/√2, (a + b)/√2)`, the energy form
`G(x, y) = y² - x²` of the turned vector equals the emission form `η(a, b) = 2ab`. -/
theorem G_rot_eq_eta (a b : ℝ) :
    ((a + b) / Real.sqrt 2) ^ 2 - ((a - b) / Real.sqrt 2) ^ 2 = 2 * a * b := by
  -- div_pow, Real.sq_sqrt (by norm_num : (0:ℝ) ≤ 2); ring
  sorry

/-- **F5 (lattice telegraph).** The two-cast walk's Fourier step matrix
`diag(e^{-ik}, e^{ik}) [[1-a, a],[a, 1-a]]` has trace `2(1-a) cos k` and determinant `1 - 2a`;
after dividing by `sqrt(1-2a)` the eigenphase obeys `cos Ω = (1-a) cos k / sqrt(1-2a)`, and since
`(1-a)² > 1 - 2a` (for a ≠ 0) the walk's frequencies are space-like after folding k near π
(p03/verify correction). Here only the algebraic core. -/
theorem telegraph_core (a : ℝ) (ha : a ≠ 0) : 1 - 2 * a < (1 - a) ^ 2 := by
  nlinarith [sq_pos_of_ne_zero ha]

end

/-! Bridge note (not code). On `LinkedPlaces.SliceIx N` (labels `(i, j)`, `N ≤ i + j`, `j < N`),
a field `φ : SliceIx N → ℝ` satisfies the rule on the grid iff it is separated there; the statement
transfers by extending φ to ℤ × ℤ. It would import `Obelisk.PlaceLattice`, which is untracked. -/

end Obelisk.J4.LatticeWave
