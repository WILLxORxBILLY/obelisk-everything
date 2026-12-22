# SPEC: an interior field meeting the exterior places at the cone's surface (scratch; every rule here is an encoding made for this test)

Slice through the centre line of a cone with top point A, opening downward at 45 degrees. `y` = distance from the centre line,
`z` = depth below A. Surface `z = y`. Outside `z < y` (within reach: `y <= 1`). Inside the cone `z > y`, `z <= 1`. Counted round the
centre line, constants dropped. Integer `n` = cells per unit distance, `h = 1/n`.

## Outside (the records' trunk with the shadow landing)

- Places `(i, j)`, `0 <= j <= i < n`: cell `y in [i h, (i+1) h]`, `z in [j h, (j+1) h]`, cut to `z < y` (so `j = i` is a half cell on the
  surface, a "surface place"). Count `a = share (i + 1/2)/n^3`, `share = 1` for `j < i`, `1/2` for `j = i`.
- Bands of surface `k = 0..n-1` (band 0 next to A, band `n-1` at the rim), `omega_k = (k + 1/2)/n^2`.
- Each place sends `e(x) >= 0` per unit count. **Landing (shadow in the slice):** a point `(y, z)` sends evenly in angle between straight
  across and straight down; the part landing between surface radii `s1 < s2` (`z <= s1`, `s2 <= y`) is
  `(2/pi) [atan(2(s2 - m)/d) - atan(2(s1 - m)/d)]`, `m = (y+z)/2`, `d = y - z`. `M(x, k)` = that for band `k`, averaged over the points of
  the cell with weight `y`. (All of a place's sending lands: the weights sum to 1.)
- Arrival per unit of surface: `arr_k = (1/omega_k) sum_x M(x,k) a(x) e(x)`.
- A share `R_k` of the arrival is sent back and shared out: `s_k = R_k arr_k omega_k / reach_k`, `reach_k = sum_x a(x) M(x,k)`;
  place `x` hears `b(x) = sum_k M(x,k) s_k`.
- Answer with gain `gamma`: `de/dt = rho (gamma b/(1+b) - e)`, `rho = 1`. At rest `e = gamma b/(1+b)`.

## Inside

- Interior cells: the twin of place `(i, j)` is the cell with radius band `j` and depth band `i`: `y in [j h, (j+1) h]`,
  `z in [i h, (i+1) h]`, cut to `z > y`. Count `v = share (j + 1/2)/n^3` (`1/2` for the surface cells `j = i`).
- Field `q >= 0` per unit count. It spreads between neighbouring interior cells with constant `D = lambda ell^2` (`ell` = "reach"):
  the flow from cell `p` to a neighbour `p'` is `C (q_p - q_p')`, with `C = D (j+1)/n` between `(radius band j, depth band i)` and
  `(j+1, i)` (needs `j+1 <= i`), and `C = D (j + 1/2)/n` between `(j, i)` and `(j, i+1)` (needs `i+1 <= n-1`). Nothing crosses the centre
  line or the base `z = 1`. It is lost at rate `lambda`.
- It is fed at the surface cell under band `k` (radius band `k`, depth band `k`) by what is not sent back:
  amount per unit time `sqrt(2) kappa ell (1 - R_k) arr_k omega_k`.
- So `dq_p/dt = (1/v_p) [ sum over neighbours C (q_p' - q_p) + feed_p ] - lambda q_p`.
- (With `ell` small the field's value at the surface tends to the old ring store `(kappa/lambda)(1 - R) arr`.)

## The split at the surface

`Q_k` = `q` in the interior surface cell of band `k`. `E_k` = `e` at the exterior surface place `(k, k)`.

- **A+** (the records' law): `R = min(1, max(0, Q))`.
- **A-**: `R = min(1, max(0, 1 - Q))`.
- **C+** (contrast, sharpening): `R = Q/(Q + E)`.
- **C-** (contrast, softening): `R = E/(Q + E)`.
  (With `chi = (Q - E)/(Q + E)`: C+ is `(1 + chi)/2`, C- is `(1 - chi)/2`. If `Q = E = 0`, take `R = 1/2`.)

"Ring stores" (the baseline): no interior field; one store per band, `d sigma_k/dt = kappa (1 - R_k) arr_k - lambda sigma_k`, and
`Q_k = sigma_k` in the laws above.

## Defaults

`kappa = 1`, `lambda = 0.75`, `rho = 1`, `n = 24`, reach `ell = 0.2` unless stated.
Starts: "top" = `e = gamma` at every place; "faint outside" = `e = 0.01`; inside "empty" `q = 0`, "faint" `q = 0.01`, "full" `q = 5`
(for ring stores `sigma` takes the place of `q`).
"Ends lit" = the run reaches a rest state with `sum_x a(x) e(x) > 1e-6`. "Mirror state" = inside empty and `R = 1` everywhere.
"Outside total" = `sum_x a e`. "Inside total" = `sum_p v q`.
