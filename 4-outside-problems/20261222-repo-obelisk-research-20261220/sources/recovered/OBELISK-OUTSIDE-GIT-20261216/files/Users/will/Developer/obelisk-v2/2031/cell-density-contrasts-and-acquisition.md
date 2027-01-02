# Cell density, uncalibrated contrasts, and acquisition pricing

Status: candidate cross-lane synthesis and measurement derivations above
[geometry](../canon/geometry.md), [fields](../canon/fields.md),
[reference](../canon/reference.md), and [measurement](../canon/measurement.md).
Adopts nothing into canon or root claims.

Provenance and review scope: folded in from the frozen Claude cross-lane
synthesis folder (`work/fold_in/`, frozen `2026-11-17` with `FILES.sha256` after
`review-fold-in.md`, `review-fold-in-2.md`, and `check_fold_in.py` passing 29 of
29 checks). **Review caveat:** edits and clarifications applied after
`review-fold-in-2.md` were not independently re-reviewed. Related threads in
[Shannon seams](shannon-seams.md),
[Geometric dynamics](geometric-dynamics-investigation.md#92-access-matched-acquisition-model),
and [Scale and location](scale-location-information.md) address interval
information and single-family calibrated balanced contrasts; this note adds the
exact gain-invariance hierarchy, Canon-volume sensitivity, two-field boundary
odds, ordered vs. unordered separation ranks, arc angular selection, fold
asymmetry, and prior-art attribution bounds.

Verification: pure-stdlib exact rational and numerical checks in
[check_cell_density_contrasts.py](check_cell_density_contrasts.py). These check
finite models and algebra, not empirical data or physical realizability.

---

## 1. Canonical cell pairing and reference volume

By [geometry §4.1–4.4](../canon/geometry.md#4-two-setpoint-admissibility) and
[fields §3](../canon/fields.md#3-boundary-height-pairing), each cell
`P = (r, θ, h)` in the exterior region `E°` (`0 ≤ b < a < 1`, boundary `Γ₀` at
`b = a`) corresponds bijectively on its meridian `θ` to an ordered pair of
boundary heights:

```
a = h          (radial setpoint height),
b = 1 - r      (vertical setpoint height),
P = (1 - b, θ, a),   d = r + h - 1 = a - b >= 0.
```

Pulling Euclidean cylindrical volume `r dr dh dθ` back along `(a, b) ↦ (1 - b, a)`
gives Jacobian determinant `-1` and pulled-back weight `r · |det| = 1 - b`:

```
r dr dh dθ = (1 - b) da db dθ.
```

Because `1 - b` factors as a single-height product `1 · (1 - b)`, its logarithm
`log(1 - b)` has zero mixed second difference off `b = a`. By contrast, a
non-product reference factor such as `exp(a b)` has mixed second log-derivative
`∂_a ∂_b (a b) = 1`.

**Declared pair-source identification (assumption, not canon):**
Declare that a pair source's upper and lower landing heights on a meridian (or
resolved sector) are the cell's setpoints `(a, b)`. Under that declaration, a
symmetric pair law `J(a, b)` is a density over cells, while the detected
association `K` incorporates per-place efficiencies `η_H, η_V` and overall rate
`λ`: `K(a, b) = λ η_H(a) J(a, b) η_V(b)`. Canon keeps geometric addresses and
observation laws strictly separated ([fields §4](../canon/fields.md#4-vocabulary-and-the-measure-first-framing)):
addressing a pair of heights does not observe a joint law there.

---

## 2. What survives unknown per-place gains

Suppose observations multiply cell densities by positive per-height gains. Which
relational functionals survive depends sharply on what those gains may depend
on:

1. **Arm-dependent per-height gains** (`log K(a, b) ↦ log K(a, b) + φ(a) + ψ(b)`):
   Exactly the **2×2 mixed second log-differences** (local log cross-ratios)
   ```
   Δ_{a,a'; b,b'} log K = log[K(a', b') K(a, b) / (K(a', b) K(a, b'))]
   ```
   survive and form a complete invariant set. On `n` heights (`n = 9` example):
   - on the strict off-boundary triangle `b < a` (`n(n-1)/2 = 36` cells), the
     gauge space has dimension `2n - 3 = 15`, leaving `(n - 2)(n - 3)/2 = 21`
     independent mixed differences (`15 + 21 = 36`);
   - including the boundary diagonal `b = a` (`n(n+1)/2 = 45` cells), the gauge
     space has dimension `2n - 1 = 17`, leaving `(n - 1)(n - 2)/2 = 28`
     independent mixed differences (`17 + 28 = 45`).

   Mixed log-differences are invariant under **any** positive product reference
   measure `m_1(a) m_2(b)` (including Canon's asymmetric volume factor `1 - b`),
   on positive support off the boundary. They are **shifted** by non-product
   reference weights (`exp(a b)`) or pair-dependent losses that fail to factor by
   height.

2. **Arm-independent per-height gains** (`φ(a) + φ(b)`):
   Strictly more survives: **balanced contrasts**, which adjoin `a > b > c > d`
   crossed contrasts such as
   ```
   log[K(a, b) K(c, d) / (K(a, c) K(b, d))].
   ```
   At `n = 9`: `27` independent invariants on the strict triangle (`n(n-3)/2`,
   `+6 = n - 3` beyond the `21` mixed differences) and `36` with the diagonal
   included (`n(n-1)/2`, `+8 = n - 1` beyond `28`). Crucially, **crossed
   contrasts depend on the symmetry of the reference measure**: multiplying `J`
   by Canon's cylindrical volume factor `1 - b` (factor `1` on upper height `a`,
   `1 - b` on lower height `b`) leaves every mixed difference unchanged while
   shifting a crossed contrast on `(a, b, c, d)` by `log((1 - c)/(1 - b))`
   (e.g. `log(0.6 / 0.8) = -0.2877`, or `log(0.6 / 0.4) = +0.4055` on heights
   `(0.8, 0.6, 0.4, 0.2)` depending on orientation). Thus uncalibrated
   crossed contrasts are only reference-measure-free for arm-symmetric product
   measures `m(a) m(b)` and symmetric arm gains; canon itself declares no
   reference measure ([reference §4.4](../canon/reference.md#4-measure-first-framing)).

3. **Angle-independent gains** (`g` independent of `θ`):
   Angular differences at fixed height pairs survive as well. On `6` heights and
   `4` meridians (`60` strict-triangle cells), `51` contrasts survive when gains
   remain arm-dependent (`54` when gains are also arm-independent), compared to
   `24` (`4 × 6`) under meridian-dependent arm-dependent gains.

**What is not gain-invariant without calibration:**
- **Mutual information and Shannon entropy:** Arbitrary positive row/column
  rescalings leave all 2×2 log cross-ratios unchanged (`0` drift) while moving
  `I(X_a; X_b)` substantially.
- **Plain moments by order through the boundary**, unless efficiencies are known
  or equal (`J` moments vs. detected-association `K` moments; see §4).

---

## 3. Two fields through the same two boundary heights

By the meridional swap `Φ(r, θ, h) = (1 - h, θ, 1 - r)`
([geometry §6.5](../canon/geometry.md#6-edge-case-verification)), an exterior cell
and its interior image meet the same two boundary heights `(a, b)` with the
horizontal and vertical setpoint arms **exchanged**. If an exterior reading
`K_E` and interior reading `K_I` use the same detectors at those heights with
overall rate/calibration factors `λ_E, λ_I`, write `L(a, b) = log(p_I(a,b)/p_E(a,b))`
and `L_obs(a, b) = log[(λ_I g_V(a) g_H(b) p_I(a,b)) / (λ_E g_H(a) g_V(b) p_E(a,b))]`:

| Detector gain assumption | Overall factors | Survives across the two fields |
|---|---|---|
| Arm-independent (`g_H = g_V`) | Equal (`λ_I = λ_E`) | Exact per-cell log odds `L(a, b)` at every cell |
| Arm-independent (`g_H = g_V`) | Unequal (`λ_I ≠ λ_E`) | Cell-to-cell differences `L(c) - L(c')` |
| Arm-dependent (`g_H ≠ g_V`) | Equal (`λ_I = λ_E`) | Ordered triple defects `L(i, j) + L(j, k) - L(i, k)` (`i > j > k`) |
| Arm-dependent (`g_H ≠ g_V`) | Unequal (`λ_I ≠ λ_E`) | Differences of triple defects and 2×2 mixed differences of `L` |
| Separate detectors (`g_E ⊥ g_I`) | Any | Only each field's single-field §2 contrasts |

Control note: it is specifically the swap's **arm exchange** that moves per-cell
odds when `g_H ≠ g_V`; without the exchange, arm-dependent gains cancel even
for unequal arms. Moreover, because `Φ` stretches volume by `(1 - h)/r = e^{-u}`
(an arm-dependent factor `e^{-s(a)} e^{+s(b)}`), volume density vs. slice density
conventions do not cancel even in the first row without declaring both fields'
reference measures.

---

## 4. Acquisition pricing: through the boundary and around the axle

### Through the boundary: unordered vs. ordered separation rank

Let `0 ≤ x_1 < … < x_n < 1` be discrete boundary heights. Consider reading an
order-`k` boundary-distance target weighted by `(a - b)^k`:

- **Unordered weight matrix** `M_{ij} = |x_i - x_j|^k` (on full support
  including the diagonal `i = j`): in exact rational arithmetic (`n = 14`, `k = 1..7`),
  - for **even `k`**, `rank(M) = k + 1` (for `n ≥ k + 1`);
  - for **odd `k`**, `rank(M) = n` (full rank). Any blind unordered linear
    mask protocol with full diagonal support therefore needs at least `n + 1`
    settings (`rank* + 1`). *Off-diagonal caveat (`review-fold-in-2.md` Q7):* if
    the support excludes the diagonal `a = b`, `rank*` (minimum rank modulo
    diagonal freedom) drops; numerical completions give `rank* ≤ 3` for `k = 1`
    and `rank* ≤ 4` for `k = 3` at `n = 6` (`1` at `n = 3`).
- **Ordered weight matrix** `(x_i - x_j)^k` (`a ≥ b`): has exact rank `k + 1` for
  **every** `k` (`1..7`).
- **Declared two-arm routed instrument (construction assumption):** Declare one
  detector mask per arm (`g_H, g_V ∈ [0, 1]^n`) with physical/logical routing so
  each landing registers exclusively on its role's arm (not forced by canon),
  under the paired-Poisson log-empty model. Expanding `(a - b)^k = Σ_m C(k,m)(-1)^{k-m} a^m b^{k-m}`
  gives a naive `3(k + 1)` masks, which collapses by linearity of one-arm masks
  (`g_H = 0` or `g_V = 0`) to **`k + 3` settings**: `k + 1` joint settings
  `(x^m, x^{k-m})` plus two collapsed one-arm settings `((1 - x)^k, 0)` and
  `(0, (1 - x)^k)`. Where full diagonal rank `n` applies, this saves at least
  `n - k - 2` settings, at the cost of `2n` detectors and the routing
  assumption.
- **Identifiability limit:** Even with routing and exact `log p_empty`, this
  reads the order-`k` target of the **detected association** `K_d`, **not** the
  pair law `J`'s own moments: two admissible `(λ, J, η_H, η_V, β_H, β_V)`
  source models can match at every two-arm mask `(g_H, g_V) ∈ [0, 1]^{2n}`
  (exact quadratic identity in `g_H, g_V`) while differing in `J`'s second
  moment (e.g. `0.17320` vs. `0.17277` in the reference model). Whether two-arm
  routing can be physically built remains open.

### Around the axle: arc Fourier selection and motion calibration

1. **Arc selection rule:** An azimuthal detector arc of width `w` integrates
   `cos(k θ)` to zero identically over orientations iff `k w` is a non-zero
   multiple of `2π`. Thus:
   - a half circle (`w = π`) is blind to every nonzero **even** order `k = 2, 4, 6, …`
     (in particular, blind to any order-2 polarity axis under any fixed or
     turned half-circle design; odd orders `1, 3, 5, …` remain visible);
   - a quarter circle (`w = π/2`) sees order `2` and misses multiples of `4`;
   - an arc with `w / π ∉ ℚ` sees every Fourier order.
2. **Calibration via motion:**
   - **Round the axle:** A fixed ring with unknown per-angle gains confounds any
     flat density with arbitrary angular modes (`fixed_i = g_i p_i`). One
     uniform arc rotated through orientations cancels its constant gain factor
     `g_arc`, recovering exact complex Fourier ratios `c_k / c_1` across all
     visible orders (assuming uniform arc response, constant gain across angles,
     and stationary density during rotation).
   - **Through the boundary:** If unknown gain lives on the **detector pair**
     rather than on fixed boundary heights, sweeping that pair across height
     pairs reads `λ e_1 e_2 J(a, b)` up to a single overall scalar, restoring
     moments of `J` identically by construction.

---

## 5. Volume-preserving folds and Shannon shortfall

For any volume-preserving involution `T` whose fixed seam carries zero mass (the
half turn `θ ↦ θ + π` or any meridional plane reflection `θ ↦ 2α - θ`), writing
`p_even = (p + p∘T)/2`:

```
H(p) = H(p_even) - JS(p, p∘T)     (bits),
```

where the Jensen–Shannon divergence `JS(p, p∘T)` equals:
- the **hidden-bit shortfall from one fair bit**, `1 - H_p(bit | folded orbit)`,
- **and** the mutual information `I_mix(label; unfolded place)` between source
  choice `{p, p∘T}` and unfolded location in an equal 50/50 mixture.

Three critical distinctions:
1. `JS(p, p∘T) ≠ I_p(bit; folded orbit)` whenever `p` puts unequal mass on the
   two halves (because `H_p(bit) < 1`).
2. Mass on the fold seam breaks the identity (`1 - H_p(bit | fold)` diverges from
   `JS`).
3. Rearrangements that preserve volume (and therefore preserve the cone's gap
   profile) can alter `JS` (e.g., on four equal cells, `(0.4, 0.4, 0.1, 0.1)` vs.
   `(0.4, 0.1, 0.4, 0.1)` have identical values multiset / gap profile yet
   `JS = 0.2781` vs. `0` bits under an adjacent-pair vs. alternate-pair fold).

Whether "polarity" refers to pure order-2 zero-odd angular structure or fold
asymmetry stays open; under pure `cos 2(θ - φ)`, `JS` vanishes for the
half turn **and** for mirrors both **along** and **across** the order-2 axis
(provided higher even harmonics share that axis), while non-aligned mirrors see
nonzero asymmetry.

---

## 6. Scale coordinates, self-similarity, and prior-art boundary

In canonical scale coordinates `s(h) = -log(1 - h)` ([reference §3.4–3.6](../canon/reference.md#3-height-coordinate-and-orientation)),
apex contraction `T_c` (`(r, D) ↦ (c r, c D)`) shifts `s ↦ s - log c`, leaving

```
u = s(a) - s(b) = log[(1 - b) / (1 - a)] >= 0
```

and `θ` invariant, and leaving mixed 2×2 log-differences untouched by per-height
gains. Notice the Pickands-coordinate ratio
`w = (1 - a) / [(1 - a) + (1 - b)] = 1 / (1 + e^u) ≤ 1/2` on cells (`a ≥ b`).

**Self-similarity hypothesis (candidate, not proved):** If a positive cell
density satisfies `p ∘ T_c = c^{-κ} p` for **every** `c ∈ (0, 1]` (a single `c`
permits periodic ripples in `log p - κ s(a)` along diagonals), then
`log p(a, b, θ) = κ s(a) + f(u, θ)`: the density factors into one single-height
power `κ s(a)` and a scale-invariant core `f(u, θ)` collapsed onto `(u, θ)`.

**Prior-art boundary (abstract-level search via OpenAlex recorded in `ACTIONS.md`):**
1. **Mixed log-differences / 2×2 cross-ratios** are classical: Holland–Wang's
   local dependence function (`∂_x ∂_y log p`) and Goodman's local odds ratio;
   under independent thinning, invariant pair structure corresponds to Oakes's
   cross-ratio function and second-order intensity-reweighted stationary point
   processes (Baddeley–Møller–Waagepetersen).
2. **Scale-gap / ratio indexing** has close classical relatives in Pickands
   dependence functions for bivariate extremes (`w = 1 / (1 + e^u)`) and wavelet
   cascades / Arneodo multifractal formalism (plus Falk–Reiss seen by title).
3. **Candidate untested gap (weak evidence from ~10 abstract searches):** No
   retrieved paper indexed local log cross-ratios jointly by Canon's two-height
   scale gap `u = log[(1 - b)/(1 - a)]` and base angle `θ` `(u, θ)`.

**Operational priority if testing a candidate system with assigned boundary heights:**
1. Test **support** (`K = 0` across distinct meridians — zero-preserving under
   arbitrary positive gains) and **independence** separately.
2. Index valid **mixed log-contrasts** (and calibrated crossed contrasts / `JS`
   when gains or motion allow) over `(u, θ)` rather than raw uncalibrated mutual
   information.
3. Benchmark out-of-sample against standard shape/coordinate baselines before
   committing to large-window fixed-detector runs.
