# SPEC: the records' trunk, with the landing rule as the only switch (scratch; nothing here is approved text)

Flat slice through the centre line of a cone with top point A, opening downward at 45 degrees. `y` = distance from the centre line,
`z` = depth below A. Surface: `z = y`. Outside: `z < y`. Everything is counted round the centre line, constants dropped.

## Lattice (the records' encoding, C-059 / C-080)

- Integer `n >= 1`. Places `(i, j)`, integers, `0 <= j <= i < n`. Place `(i, j)` is the cell `y in [i/n, (i+1)/n]`, `z in [j/n, (j+1)/n]`,
  cut to `z < y` (so `j = i` is a half cell lying on the surface: a "surface place").
- Place weight (count): `a(i, j) = share * (i + 1/2) / n^3`, `share = 1` if `j < i`, `1/2` if `j = i`.
- Bands of surface `k = 0..n-1` (band `k` is the surface between radii `k/n` and `(k+1)/n`; band 0 is next to A, band `n-1` is the rim).
  Band weight `omega_k = (k + 1/2) / n^2`.

## The system (C-080's trunk)

Each place `x` sends an amount `e(x) >= 0` per unit of its count. A landing rule gives weights `M(x, k) >= 0`: the part of what place `x`
sends that lands on band `k`.

- Arrival per unit of surface at band `k`: `arr_k = (1/omega_k) * sum_x M(x, k) a(x) e(x)`.
- Store at rest: the share sent back is `r_k = kappa arr_k / (kappa arr_k + lambda)` (uptake `kappa`, loss `lambda`).
- Reply, shared out among the places that fed the band: `s_k = r_k arr_k omega_k / reach_k`, `reach_k = sum_x a(x) M(x, k)`;
  place `x` hears `b(x) = sum_k M(x, k) s_k`.
- Answer with gain `gamma`: at rest `e(x) = gamma b(x) / (1 + b(x))`.
- A **rest state** is a solution of these equations. Silence (`e = 0`) always is one. "Lit" means not silence. The **least gain** is
  the smallest `gamma` with a lit rest state. The map "sending -> answer" keeps order, so repeated substitution from the top state
  (`e = gamma` everywhere) comes down to the greatest rest state.
- "Level sending" means `e(x)` the same at every place. Then `arr_k = e * c_k` with `c_k = reach_k / omega_k`.

## Landing rules

- **T, two points (the records' rule):** a place `(i, j)` with `j < i` has `M = 1/2` on band `i` (arm straight down) and `1/2` on band `j`
  (arm straight across); a surface place `(i, i)` has `M = 1` on band `i`.
- **S, shadow in the slice:** every point `(y, z)` of the place sends evenly in angle between straight across and straight down, in the
  plane through the centre line. The part landing between surface radii `s1 < s2` (with `z <= s1`, `s2 <= y`) is
  `(2/pi) * [atan(2(s2 - m)/d) - atan(2(s1 - m)/d)]`, `m = (y + z)/2`, `d = y - z`. `M(x, k)` is that, for band `k`, averaged over the
  points of the cell with weight `y`.
- **P, shadow spread evenly over the lit patch:** the part landing between radii `s1 < s2` is `(s2^2 - s1^2)/(y^2 - z^2)`; averaged over
  the cell with weight `y`.
- **C, shadow in three dimensions:** every point of the place is a point emitter whose beam is the right-angle cone (half-angle 45
  degrees) about the direction halfway between straight across (inward) and straight down, even per solid angle; a ray lands where it
  first meets the surface `z = r`, `0 <= z < 1`; rays that never meet it are lost (so the weights of a place may sum to a little less
  than 1). `M(x, k)` is the landed part in band `k`, averaged over the cell with weight `y`.

Under T, `c_k` at an even split is `(q^2 + n^2 - 1/4)/(4 n q)`, `q = k + 1/2`: `n/2` at band 0, `1/2` at the rim.
