/-
NOT COMPILED. Draft Lean text written by package j4-lean-ready (agent-written, 2026-11-11).
No `lake` or `lean` was run. Nothing here is adopted.

Layer 2. Imports: Mathlib only. The strip-overlap operator is built from an incidence `Ks`
(place × surface bin); S3's strip (J4_01) and R14's block structure (J4_02) are where the geometry
enters.

What it formalises (p06-loop-threshold, confirmed with the corrections of p06/verify; p15 C6,
confirmed with corrections by p15/verify; p17 P-R1):
  T2(i)   taking in more (ρ smaller) never raises any quadratic form of the loop operator; so the
          top value (Rayleigh form) is monotone in ρ and bounded by ρ_min, ρ_max times the
          mirror's: the threshold rises when more is taken in and nothing comes back
  S7c     NONEXISTENCE half without Perron-Frobenius: given a positive left vector with
          `v M = λ v`, a saturating response below the line `β y`, and `β λ ≤ 1`, the rest state is
          the only state (the existence/uniqueness half is stated with its hypotheses, sketch)
  T2(ii)  passive interior: an eigenvalue with a non-negative eigenvector is at most the largest
          column sum of `W G` (B's columns sum to ≤ 1); uniform continuum value 1/8 vs 1/π²
  P2      the exact uniform lattice: `G m m' = min·(N+1-max)`, `G T = (N+1) I`, eigenvectors
          `sin(nπm/(N+1))`, ratio of the first two values `1/(4 cos²(π/(2N+2)))` (→ 1/4)
  p15 C6  response along the first pattern `g/(1 - gλ₁)`; noise covariance `σ²(I - A²)⁻¹`

NOT drafted: strictness of T2(i) and simplicity/positivity of the first pattern (need
Perron-Frobenius for irreducible matrices, not in Mathlib as far as this package knows
[MEMORY]); the Sturm oscillation count (n-1 sign changes) of S7b(iii) [MEMORY in p06]; the
existence half of S7c beyond its statement.

Agent-added readings inherited: the loop form `e = g(M e + f)` (thread-E, agent-written); the S2
candidate split ρ (other assistant's 3c); the weightings (choices; p06 lists five). Places whose
arm misses the surface are left out of M, which is a choice of reading (p06/verify asks for the
three readings to be enumerated: lights nothing; lights a strip truncated at the base; lights only
the across point); the uniform lattice below is the first reading.
-/
import Mathlib

namespace Obelisk.J4.Loop

open Finset Matrix

noncomputable section

variable {X T : Type*} [Fintype X] [Fintype T]

/-- The loop operator with send-back share `ρ` on surface bins: `M x y = Σ_t Ks x t w t ρ t Ks y t`. -/
def loopM (Ks : X → T → ℝ) (w ρ : T → ℝ) (x y : X) : ℝ := ∑ t, Ks x t * w t * ρ t * Ks y t

/-- Its quadratic form is a weighted sum of squares. -/
theorem loopM_quad (Ks : X → T → ℝ) (w ρ : T → ℝ) (u : X → ℝ) :
    ∑ x, ∑ y, u x * loopM Ks w ρ x y * u y = ∑ t, w t * ρ t * (∑ x, Ks x t * u x) ^ 2 := by
  -- expand the square (sum_mul_sum), sum_comm
  sorry

/-- **T2(i).** More taken in (pointwise smaller ρ) never raises the quadratic form. -/
theorem loopM_mono (Ks : X → T → ℝ) (w ρ ρ' : T → ℝ) (hw : ∀ t, 0 ≤ w t) (hρ : ∀ t, ρ t ≤ ρ' t)
    (u : X → ℝ) :
    ∑ x, ∑ y, u x * loopM Ks w ρ x y * u y ≤ ∑ x, ∑ y, u x * loopM Ks w ρ' x y * u y := by
  -- loopM_quad and termwise w t ρ t s² ≤ w t ρ' t s²
  sorry

/-- The top value as a supremum of the form on the unit sphere (for symmetric M this is the
largest characteristic value; that identification uses Mathlib's spectral theorem and is not
drafted). -/
def topValue (M : X → X → ℝ) : ℝ :=
  sSup {q | ∃ u : X → ℝ, ∑ x, u x ^ 2 = 1 ∧ q = ∑ x, ∑ y, u x * M x y * u y}

/-- **T2(i), threshold form.** The top value is monotone in ρ; with the mirror `ρ = 1`:
`ρ_min · top(M₁) ≤ top(M_ρ) ≤ ρ_max · top(M₁)`; so the onset gain `1/top` rises when more is taken
in. Hardening corollary: if ρ rises with time, the onset gain falls (delayed onset), read
quasi-statically (p06/verify). -/
theorem topValue_mono (Ks : X → T → ℝ) (w ρ ρ' : T → ℝ) (hw : ∀ t, 0 ≤ w t)
    (hρ : ∀ t, ρ t ≤ ρ' t) [Nonempty X] :
    topValue (loopM Ks w ρ) ≤ topValue (loopM Ks w ρ') := by
  -- csSup_le_csSup with loopM_mono; boundedness above from |u x| ≤ 1 on the sphere
  sorry

/-- **S7c, the no-switching half (no Perron-Frobenius needed).** Let `M ≥ 0`, `v > 0` with
`Σ_x v x M x y = λ v y` (a positive left vector), `g` non-negative, `g 0 = 0`, and `g y < β y` for
`y > 0`. If `β λ ≤ 1`, the only non-negative state with `e = g(M e)` is `e = 0`. -/
theorem no_switch (M : X → X → ℝ) (hM : ∀ x y, 0 ≤ M x y) (v : X → ℝ) (hv : ∀ x, 0 < v x)
    (lam : ℝ) (hleft : ∀ y, ∑ x, v x * M x y = lam * v y) (g : ℝ → ℝ) (β : ℝ)
    (hg0 : g 0 = 0) (hgβ : ∀ y, 0 < y → g y < β * y) (hβλ : β * lam ≤ 1)
    (e : X → ℝ) (he : ∀ x, 0 ≤ e x) (hfix : ∀ x, e x = g (∑ y, M x y * e y)) : e = 0 := by
  -- If e ≠ 0, pick x₀ with e x₀ > 0; then (Me)x₀ ≠ 0 (else e x₀ = g 0 = 0), so (Me)x₀ > 0.
  -- Σ v e = Σ v g(Me) < β Σ v (Me)  (strict at x₀, ≤ elsewhere since g y ≤ β y for y ≥ 0)
  --      = β λ Σ v e ≤ Σ v e.  Contradiction.
  sorry

/-- **S7c, the switching half (statement only; sketch).** With a positive right vector `M v = λ v`,
`g` continuous, non-decreasing, bounded, `g y / y` strictly decreasing to `β` at `0⁺`, and
`β λ > 1`, there is exactly one non-zero non-negative state and it is positive at every place
(for irreducible M). For a non-symmetric loop operator the onset gain is `1/(spectral radius)`;
uniqueness and positivity need irreducibility (p06/verify correction). -/
theorem switch_on (M : X → X → ℝ) (hM : ∀ x y, 0 ≤ M x y) (v : X → ℝ) (hv : ∀ x, 0 < v x)
    (lam : ℝ) (hright : ∀ x, ∑ y, M x y * v y = lam * v x) (g : ℝ → ℝ) (β : ℝ)
    (hgc : Continuous g) (hgm : Monotone g) (hgb : BddAbove (Set.range g))
    (hdec : StrictAntiOn (fun y => g y / y) (Set.Ioi 0))
    (hlim : Filter.Tendsto (fun y => g y / y) (nhdsWithin 0 (Set.Ioi 0)) (nhds β))
    (hβλ : 1 < β * lam) :
    ∃ e : X → ℝ, (∀ x, 0 < e x) ∧ ∀ x, e x = g (∑ y, M x y * e y) := by
  -- monotone iteration from ε v (T(εv) ≥ εv for small ε since g(y)/y → β > 1/λ), bounded by sup g;
  -- the limit is a fixed point ≥ εv > 0 (Monotone convergence in finite dimension).
  sorry

/-- **T2(ii), passive interior.** If `C = B W G` with `B ≥ 0` whose columns sum to at most 1 and
`W G ≥ 0`, any eigenvalue μ with a non-negative non-zero eigenvector is at most the largest column
sum of `W G`. -/
theorem passive_bound (B WG : X → X → ℝ) (hB : ∀ i j, 0 ≤ B i j) (hBcol : ∀ j, ∑ i, B i j ≤ 1)
    (hWG : ∀ i j, 0 ≤ WG i j) (c : ℝ) (hcol : ∀ l, ∑ k, WG k l ≤ c) (μ : ℝ) (x : X → ℝ)
    (hx : ∀ i, 0 ≤ x i) (hx0 : x ≠ 0)
    (heig : ∀ i, ∑ k, B i k * ∑ l, WG k l * x l = μ * x i) : μ ≤ c := by
  -- sum heig over i: μ Σ x = Σ_l (Σ_k (Σ_i B i k) WG k l) x l ≤ Σ_l c x l; Σ x > 0.
  sorry

/-- The uniform continuum value: `∫₀¹ min(t,t')(1 - max(t,t')) dt = t'(1-t')/2`, at most `1/8`
(attained at `t' = 1/2`); against the mirror's `1/π²` the threshold can fall at most by `π²/8`. -/
theorem green_colsum (t' : ℝ) (h0 : 0 ≤ t') (h1 : t' ≤ 1) :
    ∫ t in (0:ℝ)..1, min t t' * (1 - max t t') = t' * (1 - t') / 2 := by
  -- split at t' (intervalIntegral.integral_add_adjacent_intervals): ∫₀^{t'} t(1-t') + ∫_{t'}^1 t'(1-t)
  sorry

/-! ## The exact uniform lattice (p06 P2, checked by p06/verify) -/

/-- Places covering bins `m ≤ m'` of `1..N` number `m (N + 1 - m')` (down bin `A ∈ {0..m-1}`,
across bin `B ∈ {m'..N}`). -/
theorem cover_count (N m m' : ℕ) (hm : 1 ≤ m) (hmm : m ≤ m') (hm' : m' ≤ N) :
    ((Finset.range m) ×ˢ (Finset.Icc m' N)).card = m * (N + 1 - m') := by
  -- card_product, card_range, Nat.card_Icc
  sorry

/-- `G m m' = min(m,m') (N + 1 - max(m,m'))` on `Fin N` (bins 1..N). -/
def gridG (N : ℕ) (m m' : Fin N) : ℝ :=
  (min (m.val + 1) (m'.val + 1) : ℝ) * (N + 1 - max (m.val + 1) (m'.val + 1))

/-- The second-difference matrix `T = tridiag(-1, 2, -1)`. -/
def tridiag (N : ℕ) (m m' : Fin N) : ℝ :=
  if m = m' then 2 else if m.val + 1 = m'.val ∨ m'.val + 1 = m.val then -1 else 0

/-- `G T = (N+1) I`: G is `(N+1)` times the inverse of the discrete Dirichlet Laplacian. -/
theorem gridG_mul_tridiag (N : ℕ) :
    (Matrix.of (gridG N)) * (Matrix.of (tridiag N)) = ((N : ℝ) + 1) • (1 : Matrix (Fin N) (Fin N) ℝ) := by
  -- entrywise: Σ_k G m k T k m' = 2G m m' - G m (m'-1) - G m (m'+1) (with zero beyond the ends);
  -- the piecewise-linear profile of G in its second argument has second difference -(N+1) δ.
  sorry

/-- The eigenvectors: `T v_n = 4 sin²(nπ/(2N+2)) v_n` with `v_n m = sin(nπ(m+1)/(N+1))`. -/
theorem tridiag_eig (N : ℕ) (n : ℕ) (m : Fin N) :
    ∑ k, tridiag N m k * Real.sin (n * Real.pi * (k.val + 1) / (N + 1)) =
      4 * Real.sin (n * Real.pi / (2 * N + 2)) ^ 2 * Real.sin (n * Real.pi * (m.val + 1) / (N + 1)) := by
  -- 2 sin x - sin(x - y) - sin(x + y) = 2 sin x (1 - cos y) = 4 sin² (y/2) sin x, y = nπ/(N+1);
  -- the end terms vanish because sin 0 = 0 and sin(nπ) = 0.
  sorry

/-- Hence the first two values of `G/N` are `(N+1)/(4N sin²(nπ/(2N+2)))`, n = 1, 2, and their ratio
is `sin²x / sin²(2x) = 1/(4 cos² x)`, `x = π/(2N+2)` (0.251074 at N = 23, the session's 0.251). -/
theorem ratio_first_two (x : ℝ) (hs : Real.sin x ≠ 0) (hc : Real.cos x ≠ 0) :
    Real.sin x ^ 2 / Real.sin (2 * x) ^ 2 = 1 / (4 * Real.cos x ^ 2) := by
  -- Real.sin_two_mul; field_simp; ring
  sorry

/-! ## p15 C6 by-products (corrected) -/

/-- Response along the first pattern: if `M v = λ v` and `g λ ≠ 1`, then `(I - gM)(v/(1-gλ)) = v`,
so the response to a push along `v` is `g/(1 - gλ)` (diverging as `gλ → 1`). In the convention
`e = g(Me + b)` the common-drive mean is `g(I - gM)⁻¹ b` (p15/verify). -/
theorem response_along (M : Matrix X X ℝ) (v : X → ℝ) (lam g : ℝ) (hv : M.mulVec v = lam • v)
    (hgl : g * lam ≠ 1) : (1 - g • M).mulVec ((1 / (1 - g * lam)) • v) = v := by
  -- (1 - gM)(c v) = c (1 - gλ) v
  sorry

/-- Stationary noise covariance of `e_{t+1} = A e_t + σ z_t` (A symmetric): `C = σ²(I - A²)⁻¹`
solves `C = A C A + σ² I`. -/
theorem noise_cov (A C : Matrix X X ℝ) (σ : ℝ) (hA : Aᵀ = A) (hC : C * (1 - A * A) = σ ^ 2 • 1)
    (hcomm : C * A = A * C) : C = A * C * A + σ ^ 2 • 1 := by
  -- C - A C A = C - C A A = C (1 - A²) = σ² I
  sorry

end

end Obelisk.J4.Loop
