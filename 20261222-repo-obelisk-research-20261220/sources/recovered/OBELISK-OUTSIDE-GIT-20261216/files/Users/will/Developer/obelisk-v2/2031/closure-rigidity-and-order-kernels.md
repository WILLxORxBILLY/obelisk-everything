# Macro closure rigidity, pace-driven trace, and order-kernel sufficiency

Status: candidate theory above [state](../canon/state.md) and
[fields](../canon/fields.md). Adopts nothing into canon or into any dynamical
law.

Provenance and review scope:
- **§1–§2 (`S7`, `S8`, `S11`, `S16`):** Synthesized from
  `records/runs/20261114-surface-state/STATEMENTS.md` (`tracker #226` on branch
  `claude/obelisk-breakthrough-ff14e7`), re-indexed cleanly onto the canonical
  interval cell triangle `{(i, j) : 0 ≤ j ≤ i ≤ n - 1}` where `i` is upper
  height and `j` lower height. Verified in that branch across ten review logs
  (`blind_refutation.md` through `last_look_wording.md`); here only general
  summary closure, heterogeneous paces, and the hidden-subspace dichotomy are
  carried over (omitting pre-v2 band naming and conserving-lattice bookkeeping
  `S1–S5, S9–S10, S13–S15`).
- **§3 (Order-Kernel Theorem):** Synthesized from
  `OBELISK_SYNTHESIS/07_NEW_INVESTIGATION/work/THEOREM.md` (Propositions/Theorems
  1–5 with post-review corrections applied: `check_b_corrected.py` `3 τ(V) X / r`
  start-count vs `τ(V) X / r` top-cut factor, product-law scope on Theorem 3).
  Directly upgrades the unverified historical SSEP spectral formula in
  [predictive-state.md](predictive-state.md#dynamically-generated-approximate-sufficiency).

Verification: exact rational circuit/component, closure-failure, heterogeneous
trace, and greedy order-block checks in
[check_closure_rigidity_and_order_kernels.py](check_closure_rigidity_and_order_kernels.py).

---

## 1. Rigidity of exact autonomous cell closure (`S7`, `S16`, `S11`)

Let `X` be a finite set of places or cells (`a_x`), with declared summary map
`K : ℝ^X → ℝ^m`, `(K e) = Σ_{x ∈ X} e(x) k_x`. A **circuit** is a nonzero
minimal-support vector `c` with `K c = 0`. Linking two places whenever they
share a circuit partitions `X` into **components**; a component `C` is **rich**
if `|C| ≥ 2` and `C` is not the support of a single circuit (equivalently, nullity
of `K|_C` is at least `2`). Let `I ⊂ ℝ` be an open interval and `U = I^X`.

On the discrete boundary-height triangle `X = {(i, j) : 0 ≤ j ≤ i ≤ n - 1}`
(upper height `i`, lower height `j`, matching `(a, b) = (h_i, 1 - r_j)`), two
canonical interval summaries are:
- **Two-points reading (`T^w`, `0 < w < 1`):** `T^w_k = w Σ_{j ≤ k} e(k, j) + (1 - w) Σ_{i ≥ k} e(i, k)`.
- **Flat Shadow reading (`S_k`):** `S_k = Σ_{j ≤ k ≤ i} e(i, j)`.

At **`n ≥ 3`**, both `T^w` and `S` form a **single rich component** covering the
entire triangle (whereas at `n = 2`, the 3-cell triangle forms a single circuit).

**Theorem (`S7`, No-nonlinear-closure rigidity).** Consider local kinetics
`d e(x)/dt = f_x(e(x), K e, z, t)` where `f_x` is continuously differentiable in
its first argument and `z, t` range over arbitrary external states/times. The
summary is **closed** (`Σ_x k_x f_x(e(x), K e, z, t) = Ψ(K e, z, t)` on `U`)
**if and only if** on every non-singleton component (when every multi-place
component is rich):
- For every rich component `C` and every reachable `(y, z, t)` (`y = K e`),
  there exist scalars `τ_C(y, z, t)` and `g_x(y, z, t)` such that
  ```
  f_x(u, y, z, t) = g_x(y, z, t) - τ_C(y, z, t) · u     for all x ∈ C
  ```
  and valid `u` in `{e(x) : e ∈ U, K e = y}`. Every cell in the rich component
  must share **the exact same instantaneous linear relaxation rate `τ_C`** (no
  nonlinear self-term `u²`, and no cell-by-cell rate heterogeneity across `C`).
- On a single circuit (`n = 2`), non-affine closed laws can exist.

**Theorem (`S16`, Combined inter-cell trade and answer rigidity).** Suppose cells
also exchange amounts along a summary-dependent rate matrix `Q(K e, z, t)`
(`Q_{x' x} = r(x → x')`, column sums `-κ(x)`), giving
`d e/dt = Q(K e, z, t) e + (f_x(e(x), K e, z, t))_x`. Whenever all cells lie in
rich components, `K e` closes autonomously iff:
1. every `f_x` has the rigid affine form `g_x - τ_x · u` (`τ_x` may depend on
   `(y, z, t)`), and
2. `K` is an exact closed state for `Q(y, z, t)` with `-∂f_x/∂u` added to the
   removal rate `κ(x)` at each cell (`n ≥ 6` `T^w` closure forces uniform total
   removal `κ(x) + τ_x` across every cell of the triangle).

**Hidden-subspace dichotomy (`S11`, exact check `3 ≤ n ≤ 8`):** Under uniform
local link exchange preserving the symmetric `T^{1/2}` summary, the largest
dynamics-invariant subspace invisible to the summary (`ker(K)`) has full
dimension `n(n - 1)/2`; by contrast, for `flat Shadow`, `ac` alone, or `(dn, ac)`
jointly, the largest law-invariant hidden subspace is `{0}` (nothing stays
unseen dynamically).

---

## 2. Heterogeneous paces create irreducible trace dimension (`S8`)

Suppose local relaxation has the affine form required by `S7`,
`d e(x)/dt = τ_x (G_x(K e, z, t) - e(x))` with `dz/dt = g(K e, z, t)`, except
that cells split into `m` distinct pace classes `X_1, …, X_m` carrying positive
constants `τ^(1), …, τ^(m)`. Put `y^(g) = Σ_{x ∈ X_g} e(x) k_x`.

1. **Exact minimal macro closure:** `(y^(1), …, y^(m), z)` is autonomously
   closed (`d y^(g)/dt = τ^(g)(Σ_{x ∈ X_g} G_x k_x - y^(g))`), and **no smaller**
   summary preserves both `(K e, z)` and future evolution: two initial states
   produce identical future paths `(K e(t), z(t))` (`t ≥ 0`) **iff** they agree
   on `z` and **all `m` pace-class projections `y^(g)`**.
2. **Trace dimension & hidden kernel:** The independent coordinates of
   `(y^(1), …, y^(m))` number **`Σ_g rank(K|_{X_g})`**, while patterns that
   never affect `(K e, z)` form a space of dimension `Σ_g (|X_g| - rank(K|_{X_g}))`
   (counting independent cycles in the `(b, a + 1)` cut-point graph for `Shadow`,
   or `|X_g| - v_g + b_g` for `T^{1/2}`). This is the continuous-time analog of
   why unheld fast hidden components produce apparent history-dependent switching
   under finite-window probes.

---

## 3. Multi-time Order-Kernel sufficiency (`THEOREM.md`)

Let `X` be a finite set of cells carrying particle configurations `η ∈ ℕ^X`
under a continuous-time transition law with single-particle response
`y_t(x) = P_x(X_t ∈ O)` to an observed target region `O ⊂ X` and linear duality
`m_t(η) := E[Y_t | η_0 = η] = Σ_x η(x) y_t(x)` (`Y_t = η_t(O)`). This holds both
for **independent walkers (IW)** with arbitrary rates and **symmetric exclusion
(SE)** with symmetric rates `q(x, y) = q(y, x)` (Proposition 5: SE has affine
one-point generator `L η_x` iff `q` is symmetric, ruling out directed asymmetric
exclusion closures).

Suppose `X` carries an integer **depth order** `d : X → ℤ` (for cells `(b, a)`,
discrete departure `d = a - b` is the canonical depth) satisfying:
- **(Ord):** `y_t(x)` depends on `x` only through `d(x)` and is **non-decreasing
  in `d`** (`(Ord+)`: `d(X_t)` is a birth–death chain on depths and `O = {d ≥ 1}`,
  which guarantees `(Ord)` by coupling).
- **(NC):** initial occupation law `μ` has `Cov(η(x), η(y)) ≤ 0` for `x ≠ y`,
  with `ρ_x = E η(x)`, `χ_x = Var η(x)`, `X_tot = Σ χ_x`, `N̄ = Σ ρ_x`. (True
  for product Poisson/Bernoulli, deterministic starts of IW, and SSEP started
  from deterministic or product laws by Liggett 1985 / Borcea–Brändén–Liggett.)

**Theorem 1 (Greedy depth-block predictive sufficiency):** Build at most `r`
consecutive depth intervals (`greedy blocks` accumulating mass `≤ Σ a_j / r`,
top depth `b_i`, lower interior `B_i^-` having `a(B_i^-) ≤ X_tot / r`), and let
`M(η)` record the coarse block particle counts. Then:
1. **(Uniform `L²` mean-response bound, every `t ≥ 0`):** Using `≤ r` blocks of
   `χ`:
   ```
   E[(m_t(η) - E[m_t(η) | M(η)])²]  ≤  max_i χ(B_i^-)  ≤  X_tot / r.
   ```
   In fluctuation units (divided by `√N̄`, whenever `χ_x ≤ ρ_x`), error is
   **`≤ 1 / r`**, independent of lattice size, transition rates, and horizon `t`.
2. **(Time-integrated bound on `[0, T]`):** Writing `τ(V) = ∫₀^T y_t(d_max) dt`:
   with `M` recording **cut counts at block tops**, the time-integrated MSE is at
   most **`τ(V) X_tot / r`** (with block counts themselves, `3 τ(V) X_tot / r`;
   *corrected post-review from an initial factor-1 overclaim*).
3. **(Multi-time conditional law under IW + `(Ord+)`):** Refining the `χ`-blocks
   with `ρ`-blocks gives `≤ 3r` blocks whose coarse counts control the full `L`-time
   conditional distribution in squared Wasserstein-2 distance:
   ```
   E W_2²(Law(Y_{t_1..t_L} | η), Law(Y_{t_1..t_L} | M(η)))  ≤  L · (2 N̄ + 2 X_tot) / r,
   ```
   hence **`≤ 4 L / r`** in fluctuation units whenever `χ_x ≤ ρ_x` (`W_2` for SE
   is open). Without `(NC)`, the variance term `2 E Var(m_t | M)` remains the
   exact residual bottleneck.

**Theorem 2 (Exponential failure when depth order `(Ord)` breaks):** For every
`m ≥ 2`, a `2^m`-start-cell **binary-delay chain** (no common depth order `(Ord)`
across horizons `t_0, …, t_{m-1}`) satisfies
`max_{i < m} E Var(m_{t_i} | M) ≥ ((m - r)/(4m)) X_tot - δ` for every `r` linear
statistics—forcing `r ≥ 3m/4` (`log₂`-growing dimension) to reach `X_tot/16`,
against constant `r = 16` under `(Ord)`.

**Theorem 3 & Scope (Sharpness of `1/r` and cone neutrality):** Under linear
decoders on uncorrelated product fluctuations for the pure-transport sharp front
(`y_t(x) = 1{x > v t}`), `sup_t E Var(m_t | M)` is bounded below asymptotically
by `X_tot / (π²(r + ½))`, proving the `1/r` rate is optimal up to `π²` for
product laws (though strictly negatively correlated laws like one walker per pair
of depths can have far smaller error than `X_tot / r`). Consistent with
[FRONTIER.md §E](../FRONTIER.md), Proposition 4 notes the cone enters only
through the depth profile `χ(V_k)` of cells at equal departure, not through a
special `45°` law.
