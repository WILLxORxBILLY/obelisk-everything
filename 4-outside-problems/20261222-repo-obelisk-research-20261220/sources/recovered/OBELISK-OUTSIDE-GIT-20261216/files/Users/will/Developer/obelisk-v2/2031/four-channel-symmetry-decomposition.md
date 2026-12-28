# Four-channel parity decomposition under the mirror and half-turn

Status: candidate symmetry and measure derivations above
[geometry](../canon/geometry.md) and [fields](../canon/fields.md). Adopts
nothing into canon or into any dynamical law.

Provenance and review scope: synthesized from Lean 4 candidate modules
`Obelisk/FourChannels.lean` (18 definitions, 109 theorems),
`Obelisk/MirrorMeasure.lean` (4 definitions, 11 theorems), and
`Obelisk/Collapse.lean` on branch `claude/polarity-axes-488038` (commits
`668ae57d`, `ea7dd80c`, `f528f63b`; tracker #246). **Review caveat:**
`review-four-channels.md` reviewed tree `c68798cf` ("Pass with changes, 12
findings; no proof had to change"). Subsequent fixes in `applied-four-channels.md`
— adding `rad`, `density_times_radius`, and `kept_density_flat` for Finding 1,
rewording moment/order caveats, and commit `f528f63b` clarifying `dep = r - D`
as solely a coordinate — were **not** independently re-reviewed or rebuilt via
`reproduce.sh`. Pre-v2 "moving-cell" or dynamical readings of departure are
excluded here: `dep` is only the coordinate normal through the slanted surface
along which density moments are taken.

Verification: pure-stdlib algebraic, finite-difference, and 2D-quadrature
checks in [check_four_channel_symmetry.py](check_four_channel_symmetry.py),
using [canon_model.py](../math/py/obelisk_canon/canon_model.py).

---

## 1. Abstract four-channel algebra for two commuting involutions

Let `S, R : V → V` be two linear involutions on a real vector space (`S² = I`,
`R² = I`) that commute (`S ∘ R = R ∘ S`). Define the four projectors for
`ε, η ∈ {+1, -1}` (`FourChannels.chan`):

```
Π_{ε, η}(f) = 1/4 · (f + ε S(f) + η R(f) + (ε η) S(R(f))).
```

Exact algebraic consequences (`chan_sum`, `chan_first`, `chan_second`,
`chan_chan`, `chan_chan_other`, `chan_unique`):
- `f = Π_{++} f + Π_{+-} f + Π_{-+} f + Π_{--} f` (unique direct-sum split).
- `S(Π_{ε, η} f) = ε Π_{ε, η} f` and `R(Π_{ε, η} f) = η Π_{ε, η} f`.
- `Π_{ε, η}` are mutually orthogonal idempotents (`Π_{ε, η} ∘ Π_{ε', η'} = δ_{εε'} δ_{ηη'} Π_{ε, η}`).

**Linear vs. nonlinear mixing:** Any linear map commuting with `S` and `R` keeps
all four channels invariant forever (`chan_commute`, `chan_iterate`). Nonlinear
maps preserve the kept subspaces of `S` and `R` separately (`kept_stays`), but
**mix reversed channels** (`two_make_third`): multiplying two reversed components
produces the third because the signs form the Klein four-group `Z₂ × Z₂`
(e.g., `(+-) · (-+) ↦ (--)`).

**Smooth selection rules (`four_selection`, `counts_rule`):** For a smooth
response `F` on a normed space invariant under both `S` and `R` around a
`(+, +)` base point, an order-`k` multilinear derivative taking `a` arguments of
kind `(+-)`, `b` of kind `(-+)`, and `c` of kind `(--)` vanishes unless

```
(-1)^{b + c} = +1    AND    (-1)^{a + c} = +1,
```

which by arithmetic (`counts_rule`) holds **if and only if `a, b, c` are all
even or all odd**. Reading off `four_selection` + `counts_rule` (and noting
nothing proves any channel actually shows):
- **Order 1:** only `(+, +)` can show.
- **Order 2:** each reversed channel can appear only through its own square; no
  cross-term between two distinct reversed channels can appear.
- **Order 3:** first order where all three reversed channels can couple
  together (`a = b = c = 1`, all odd; realized by the polynomial example `x y z`
  in `triple_shows`).

*Broken-symmetry caveat:* Once one involution (say `S`) is broken, `four_selection`
no longer applies; the unbroken involution `R` still restricts its reversed
channels via the single-involution rule (`GapSelection.higher_order_selection`).

---

## 2. Specialization to the cone: Mirror × Half-Turn

On the active mirror domain `dom = { p = (x, h) : 0 < r ≤ 1, 0 ≤ h < 1 }`
(with `r = ‖x‖`, `D = 1 - h`, excluding the centerline `r = 0` and apex level
`h = 1`):
- **Meridional mirror (`Φ` / `mirrorMap`):** `Φ(x, h) = ((D / r) x, 1 - r)`,
  swapping `(r, D) ↦ (D, r)` and fixing the direction `dirOf(x) = x / r`
  ([geometry §6.5](../canon/geometry.md#6-edge-case-verification)).
- **Azimuthal half-turn (`flip`):** `(x, h) ↦ (-x, h)` (`θ ↦ θ + π`), a
  candidate encoding of polarity exchange (`Obelisk.Polarity`) — **not** a
  primitive forced by canon.

Properties on `dom`:
1. `Φ` and `flip` are commuting involutions (`mirrorMap_mirrorMap`,
   `mirrorMap_flip`), exchanging `C ∩ dom` and exterior `E ∩ dom`.
2. **Orbits (`flip_ne`, `mirror_flip_ne`, `mirrorMap_eq_self_iff`):** Points off
   the slanted surface `surf = { r = D ∈ (0, 1] }` have **4 distinct orbit
   images** `{ p, Φ p, flip p, Φ(flip p) }`. Points on `surf` (including the
   base rim `r = 1, h = 0`, excluding apex `h = 1`) are fixed by `Φ` and have **2
   images** `{ p, flip p }`.
3. **Hidden distinction (`unordered_pair`, `hidden_side`):** On `dom`, specifying
   sum `r + D`, product `r D`, and direction `x / r` determines `{ r, D }` up to
   order, leaving exactly **one binary sign hidden**: the sign of
   ```
   dep(p) = r - D = r + h - 1,
   ```
   where `dep(Φ p) = -dep(p)` and `dep(flip p) = dep(p)` (`dep_mirror`,
   `dep_flip`). Inside cells `dep ≥ 0` equals canonical departure; on the
   surface `dep = 0`.
4. **Convention outside `dom` (not derived):** Extending `Φ` as the identity
   off `dom` sets `Φ`-reversed channels to zero at the centerline and apex by
   definition alone (`reversed_zero_off_dom`). True `Φ` has no value at `r = 0`
   (places approaching `r = 0` map near the apex plane `h = 1`).

---

## 3. Volume Jacobian (`MirrorMeasure`) and power-`s` field mirrors

Write `r = ‖x‖` and `D = 1 - h`. On `quarter = { 0 < r, h < 1 }`, `Φ` is a
differentiable bijection onto itself with derivative `mirrorDeriv p` whose
determinant is (`hasFDerivAt_mirrorPt`, `det_mirrorDeriv`):

```
det DΦ(p) = -(D / r).
```

By Mathlib change-of-variables (`integral_image_eq_integral_abs_det_fderiv_smul`),
for **every** real function `f` (with Lean's Bochner convention returning `0` if
non-integrable; `integral_mirror_quarter`, `integral_mirror`):

```
∫_dom (D / r) · f(Φ p) dp = ∫_dom f(p) dp.
```

Define the **power-`s` mirror** of a field `c : Point → ℝ` on `dom` by
`(mirrorPow s c)(p) = (D / r)^s c(Φ p)` (with `stretch = 1` outside `dom`).
Three exponents have distinct meanings:

| Power `s` | Action on `dom` | Geometric / measure role | Behavior at `surf` (`0 < a < 1`) |
|---|---|---|---|
| `s = 0` | `(mirrorPow 0 c)(p) = c(Φ p)` | Pointwise value in place | `Φ`-reversed vanishes on `surf`; `Φ`-kept is **even** and has **zero normal slope** (`kept_flat_through_surface`) |
| `s = 1/2` | `U_Φ f = √(D/r) f∘Φ` | Unitary involution in `L²(dom)`: preserves norms (`size_mirror`) and makes the 4 channels orthogonal (`channels_orthogonal`) | Square-integrable amplitude weighting |
| `s = 1` | `Φ_* c = (D/r) c∘Φ` | **Probability density / amount pushforward**: keeps total mass over `dom` (`mass_mirror`) and satisfies `∫ (Φ_* c) g = ∫ c (g∘Φ)` (`pairing_mirror`) | **NOT generally flat!** e.g. `c(p) = 1/r` is `(+, +)` at `s = 1` yet has normal slope `-1/a² ≠ 0` (`g'(0) = -g(0)/a`). Instead **`rad · c`** is kept/reversed at `s = 0` and has zero slope (`density_times_radius`, `kept_density_flat`). |

*Critical distinction (`applied-four-channels.md` Finding 1):* Never claim kept
densities (`s = 1`) are flat through the slanted surface; the zero-slope law
applies to functions read at `s = 0` — hence for a density `c` at `s = 1`, it
applies to **`r · c`**, the density per unit `(r, D, θ)` coordinate volume. Rules
that read values **only on `surf`** (`surface_rule_blind`) cannot distinguish or
couple `Φ`-reversed channels `(-, +)` and `(-, -)` at any power.

---

## 4. Density moments and four-amount entropy split

### Directional density moments (`moment2`)

For a unit pole `u` (`dirCos u p = ⟨x, u⟩ / r`), define the `(j, k)` moment of
density `c` with `(Φ, flip)`-blind weight `w` over `dom`:

```
moment2(c, w, u, j, k) = ∫_dom c(p) · w(p) · dep(p)^j · dirCos(u, p)^k dp.
```

Because `Φ_*` swaps sign of `dep` (via `pairing_mirror`) and `flip` reverses
`dirCos`, pure `(ε, η)`-eigenfields satisfy exact selection rules
(`moment2_mirror`, `moment2_fieldFlip`, `moment2_channel_null`,
`moment2_fieldChan_null`):

```
moment2(c_{ε, η}, w, u, j, k) = 0    unless  ε = (-1)^j  and  η = (-1)^k.
```

**Two explicit limits (`review-fold-in-2` / `applied-four-channels.md` Finding 2):**
1. Linearity `moment2(c) = Σ moment2(c_{ε,η})` is **not** guaranteed without
   individual integrability of all four channels (non-integrable Bochner terms
   read zero).
2. **`moment2` does not detect all channel content:** e.g., with `w = 1`, any
   density odd across the pole axis `f(r, h) · ⟨x, u_⊥⟩ / r` lies strictly in a
   `flip`-reversed channel (`η = -1`), yet every `moment2(..., j, k)` vanishes
   identically because `dep` and `dirCos(u, ·)` are both symmetric across `u_⊥`.

### Four-amount entropy split (`four_split`, `four_erased_le`, `four_erased_eq_iff`)

For four nonnegative masses `(a, b, c, d)` (`a + b > 0`, `c + d > 0`) on a
generic 4-point orbit:

```
H(a, b, c, d) = H_tot + H_pair(a+b, c+d) + H_within(a, b) + H_within(c, d)
```

(writing `negMulLog` terms and `binEntropy` with base `e`, i.e., `2 log 2` nats =
`2` bits per unit mass at saturation). What is hidden across the collapse of
each 4-orbit is bounded above by `(a + b + c + d) · (2 log 2)` nats (**2 bits
per unit mass**), attaining equality **iff `a = b = c = d`**. This is stated
algebraically for four numbers (the chain rule of Shannon entropy applied three
times via `Collapse.pair_split`); it is not proved in Lean as an integral over
a continuous density's mirrored quadrants, and on `surf` (2-point orbits) the
collapse drops back to `Collapse`'s 1-bit pair bound.

---

## 5. Non-smooth kinks, broken-symmetry bounds, and canon shape dualities

Additional verified results from `Obelisk/GapSelection.lean` (`polarity-axes-488038`,
reviewed `pass with changes`, post-edit unreviewed) and canon checks (`282f6875`
Turn 90):

1. **Non-smoothness loophole (`kink_can_show`):** First-order vanishing of
   `flip`-reversed disturbances in `four_selection` (`§1`) assumes
   differentiability at the symmetric base. For a threshold or absolute-value
   gap rule such as `G(x) = |x|`, the exact mirror law `F(+δ) = F(-δ)` still
   holds, **yet first-order response scales linearly in disturbance magnitude**
   (`G(0 + δ) - G(0) = |δ|`). Smooth-derivative theorems (`odd_orders_vanish`)
   are silent at kinks.
2. **Almost-commuting dynamics (`approx_iterate`, `approx_selection`,
   `approx_sign_blind`):** If one step `Φ` is `L`-Lipschitz (`dist(Φ y, Φ z) ≤ L · dist y z`),
   commutes with `σ` along the trajectory up to `ε` (`dist(Φ(σ(Φ^n x)), σ(Φ(Φ^n x))) ≤ ε`),
   and `G` is `K`-Lipschitz and `η`-blind (`|G(σ y) - G y| ≤ η`), then the
   sign-telling response after `T` steps is quantitatively bounded:
   ```
   |futureGap(Φ, G, T, x₀ - δ) - futureGap(Φ, G, T, x₀ + δ)| ≤ K ε (1 + L + … + L^(T-1)) + η.
   ```
   Under parameter-covariant symmetry (`family_blind`: half-turn of state is
   compensated by `β ↦ τ β`), exact parity flips to the sign of `τ`.
3. **Exact canon shape identities complementary to the mirror:**
   - **Contraction commutation (`T_c ∘ Φ = Φ ∘ T_c`):** On `dom` (with
     `c r, c D` scaled jointly toward the apex), `Φ(T_c p) = T_c(Φ p)`, leaving
     the volume stretch `D / r` constant along every apex ray.
   - **Partition of unity (`d + D + b = 1`):** For any cell `(r, θ, h)`,
     departure `d = r + h - 1`, apex depth `D = 1 - h`, and lower setpoint
     height `b = 1 - r` sum identically to `1`.
   - **Volume-preserving `d ↔ D` duality:** On `E° \ {(1, θ, 0)}`, the
     involution `(r, θ, h) ↦ (r, θ, 2 - r - h)` stays inside `{0 < h' < 1, 1 - h' < r ≤ 1}`
     with unit Jacobian `|∂h'/∂h| = 1` and maps `d ↦ D`, `D ↦ d`. Hence under
     uniform Euclidean cell volume, departure `d` and apex depth `D` share the
     exact same tail distribution `vol{D ≥ z} = vol{d ≥ z} = (π/3)(1 - z)²(2 + z)`.
