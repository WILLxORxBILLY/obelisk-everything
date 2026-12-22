# SPEC of the three candidate joins (scratch; every model here is an unapproved candidate)

Everything is axially symmetric around the vertical centre line through the top point A. `y` is horizontal distance from the
centre line, `z` is depth below A. All amounts and counts are "per 2*pi" (the factor 2*pi is dropped everywhere).

## 1. Lattice

- Integer `n >= 2`: cells per unit distance. Cell size `h = 1/n`.
- Places `(i, j)`, integers, `0 <= j <= min(i, n-1)`, `0 <= i < I`. `i` is the radius band (`y` between `i/n` and `(i+1)/n`),
  `j` is the depth band (`z` between `j/n` and `(j+1)/n`).
- The **core** is the set of places with `i < n` (inside distance 1 of the centre line). **Surface places** are `(k, k)`, `k = 0..n-1`.
  (The surface is the 45-degree line `z = y`; places lie on the side `z <= y`.)
- `share(i, j) = 1` if `j < i`; `share(i, i) = 1/2` ("file share", the default).
  Variant "true share": `share(i, i) = 1/2 + 1/(12 (i + 1/2))`.
- Count of a place: `a(i, j) = share(i, j) * (i + 1/2) / n^3`. Departure: `d(i, j) = (i - j)/n`.
- Links and base rates, **per unit m** (the model's step count; define `t = m / n^2`):
  - radius link `(i, j) <-> (i+1, j)` whenever both places exist:
    rate out `(i,j) -> (i+1,j)` is `P(i)/share(i, j)`, rate back is `Q(i)/share(i+1, j)`,
    with `P(i) = 2(i+1)/(2i+1)`, `Q(i) = 2(i+1)/(2i+3)`;
  - depth link `(i, j) <-> (i, j+1)` whenever both places exist: rate down is `1/share(i, j)`, rate up is `1/share(i, j+1)`.
  - Nothing flows through any other boundary: not through the top (`j = 0`), not through the surface, not through the floor
    (`j = n-1`, outside the core), not through the outer edge.
- `netFlow(x)` = sum over the links of place `x` of (rate in * amount of neighbour - rate out * amount of x).
- The exterior must behave as unbounded: the outer edge has to be far enough (or treated by a far-field reduction you can justify)
  that the reported numbers do not depend on it. Test this.

## 2. Bands, landing weights, stores, reply

- Bands `k = 0..n-1` (band `k` is the ring of the surface at radius band `k`). `omega_k = (k + 1/2)/n^2`.
- Landing weights for a core place `x = (i, j)`: if `i == j`: `M(x, i) = 1`. Otherwise `M(x, i) = w_d` (the "down" arm) and
  `M(x, j) = w_a` (the "across" arm). Even split (default): `w_d = w_a = 1/2`. Variants: all down `(1, 0)`, all across `(0, 1)`.
- `reach_k = sum over core places of a(x) M(x, k)`.
- Stores `sigma_k`, with `r_k = min(1, max(0, sigma_k))`.
- Store law (all joins): `d sigma_k / dm = kappa (1 - r_k) arr_k - lambda sigma_k`.
- Reply: `sent_k = rho * r_k * arr_k * omega_k / reach_k` (`rho = 1` except in the repaired Join 2),
  `b(x) = sum_k M(x, k) sent_k` for core places, `g(b) = gamma b / (1 + b)`.

## 3. The joins

Amount at place `x` is `u(x)`. `mu` is a loss rate applied at every place.

- **Join 1** (arrivals as in the trunk): `arr_k = (1/omega_k) sum over core places of M(x, k) u(x)`.
  `du/dm = netFlow - mu u + [x in core] tau (a(x) g(b(x)) - u(x))`.
- **Join 2, repaired**: `arr_k = alpha u(k, k) / omega_k` (amount of surface place `k`), reply factor `rho`.
  `du/dm = netFlow - mu u + [x in core] tau a(x) g(b(x)) - [x = surface place k] (1 - r_k) alpha u(k, k)`.
  Surface taking: `T_k = (1 - r_k) alpha u(k, k)`.
- **Join 3** (makes no amount): arrivals, stores and reply as in Join 1; `du/dm = netFlow' - mu u`, where `netFlow'` uses
  modified rates on two kinds of moves that **start at a core place** and lower the departure:
  - "across" moves: the inward radius move `(i+1, j) -> (i, j)` with `i + 1 < n`;
  - "down" moves: the depth move `(i, j) -> (i, j+1)` with `i < n`.
  - **As written**: the rate of an across move is multiplied by `1 + theta_a g(b(source))`, of a down move by
    `1 + theta_d g(b(source))`; the opposite moves keep their base rates.
  - **Fitted variant** (a different discretisation of the same drift): with `p = theta * (g(b(A)) + g(b(B)))/2` for the two ends
    A, B of the link, the favoured move's rate is multiplied by `p/(1 - exp(-p))` and the opposite move's rate by `p/(exp(p) - 1)`.
  - **Always-on variant**: replace `g(b(.))` in the pull by the constant `gamma` at every core place (stores then play no part).
  - "Balanced" means `theta_a = theta_d`; "across only" `theta_d = 0`; "down only" `theta_a = 0`; "tilt 2:1" `theta_a = 2 theta_d`.

## 4. Holding the physics fixed when the grid is refined

Rates per unit t are held fixed; per unit m that means

- `tau = 36/n^2`, `lambda = 27/n^2`, `mu = mu_t/n^2` with `mu_t = 4` (Joins 1, 2) or `mu_t = 0` (Join 3 runs here);
- Join 1 and Join 3: `kappa = 36/n^2`;
- repaired Join 2: `kappa = 1` (a pure number), `alpha = 6 alpha6 / n` with `alpha6 = 1` unless stated, `rho = n^2/36`;
- Join 3: `theta_a = c_a / n`, `theta_d = c_d / n` (so the drift speed `c g` per unit t is fixed). `gamma = 4` in all Join 3 runs.
  "Drift level" means `c * gamma` (e.g. `c_a = 6` is drift level 24, and is `theta_a = 1` on the `n = 6` grid).

At `n = 6` these are `tau = 1, kappa = 1, lambda = 0.75, mu = 1/9, alpha = 1, rho = 1`.

## 5. Starts and measures

- Even start of density `E0` inside distance 1: `u(x) = E0 a(x)` on core places, `0` elsewhere, stores `0` unless stated.
- "Top state" at gain gamma: Join 1: `u = gamma a` at every place, stores 1. Join 2: `u = (tau gamma / mu) a` at every place, stores 1.
- `U = sum u`, `U_core = sum over core`, inside share `S(t) = U_core(t)/U(0)`.
- `M = sum d u / U`, `M_core = (sum over core of d u)/U_core`.
- Face flow `Lambda = sum over j of [P(n-1)/share(n-1, j) * u(n-1, j) - Q(n-1)/share(n, j) * u(n, j)]` per unit m; per unit t multiply by `n^2`.
- Join 2 taking `sum_k T_k` and what is made `sum over core of tau a g(b)`, per unit m; per unit t multiply by `n^2`.
- "Share near A": the part of `U_core` held in places with `i < n/6`.
- "Lit": a rest state with `U_core > 0`. "Silent": `u = 0`. "Least gain": the smallest gamma with a lit rest state.
  "Middle state": the unstable rest state between silence and the lit state.
- "Least start": the smallest even start density (stores empty) from which the run ends lit.
