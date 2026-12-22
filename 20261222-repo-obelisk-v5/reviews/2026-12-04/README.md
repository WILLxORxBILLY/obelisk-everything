# What survives the December 4 cross-session review

A cell's two labeled depths determine the travel distance of a particular reflected ray, the volume swept by its square, and a dimensionless ratio of distances. Only one of their **means** changes under the four-bin pairing swap. The same ordered table computes all three. To make the cubic reading a physical measurement, one would have to specify how a cell couples to that swept volume. No such coupling follows from the square.

The [calibrated mask experiment](aperture.md) tests the stronger flat fixture from the surface-terminal branch; the [constructive rival](aperture-rival.md) recovers its result.

The [26-item inventory](fork-inventory.md) follows the exploratory Claude fork in its own numbering. The [session census](session-index.md) locates the other Claude and Gemini exchanges, and the [primary-source review](literature.md) checks the boundary, thermal, magnetic and stochastic claims. The [review fixtures](original/README.md) recover the computations that previously lived in temporary folders. The baseline for these documents is v5 `d9dc8e5`.

## Three calculations on the same cell

Write the radial setpoint depth as $x=1-h$ and the vertical setpoint depth as $y=r$. Then $0<x\le y\le1$ and $d=y-x$. In the meridian, the cell sits at (depth, radius) $(x,y)$ and its partner at $(y,x)$.

**First hit and first return.** A point $(z,z)$ on the wall is at squared distance $d^2/2+2(z-(x+y)/2)^2$ from the cell. The unique closest point is the midpoint. A specular ray that retraces its one reflected segment must strike normally there. At constant speed $c$ it hits at $d/(\sqrt2 c)$ and returns at $\sqrt2 d/c$. The two setpoints themselves are at distance $d$. At $d=0$ there is no separate flight. This calculation selects a ray and a reflecting interface; apex emission, a returning wave amplitude, and a detector are additional choices. A flat diagonal mirror has the same ray.

**Revolved volumes.** Both halves of the square have meridional area $d^2/2$. Revolve through the full azimuth and integrate disks. The exterior volume is $\pi\int_x^y(y^2-z^2)dz=\pi d^2(x+2d/3)$. The interior volume is $\pi\int_x^y(z^2-x^2)dz=\pi d^2(x+d/3)$. Their difference is $\pi d^3/3$. An angular sector receives its fraction of the full turn. This accounts for the ring weight. It does not assign an energy or a stored field value to either triangle.

**One nat, with the measure specified.** Normalized exterior volume has density $3y$ on the triangle (the azimuth integrates out). At fixed $y$, $U=x/y$ is uniform on $(0,1)$, so $E[-\log U]=\int_0^1-\log u\,du=1$. Uniform meridional area gives the same conditional law. Pulling normalized interior volume back through the mirror gives density $6x$ and conditional density $2u$, hence mean $1/2$. The density ratio for the two *normalized* laws is $y/(2x)$, so their directed relative entropy in the exterior-to-interior direction is $1-\log2$. There is no universal bit cost of a mirror operation here.

## Which of these means remembers pairing?

Take aligned pairs $(a,c),(b,e)$ with equal weight, and crossed pairs $(a,e),(b,c)$, with $0<a<b\le c<e$. Each endpoint distribution stays fixed. Both mean ray-return length and mean log ratio agree, because their readings split into a function of each endpoint. The full distribution of delays can still distinguish the two preparations under a suitable timed protocol.

For the mean exterior-minus-interior swept volume, crossed minus aligned gives

$$
\frac{\pi}{6}\big[(e-a)^3+(c-b)^3-(c-a)^3-(e-b)^3\big]
=\frac{\pi}{2}(b-a)(e-c)(c+e-a-b)>0.
$$

At the arena midpoints $(1,3,5,7)/8$ the difference is $\pi/32$. On a flat table, assigning $(y-x)^3$ to a pair reproduces it exactly after multiplication by $\pi/3$. Thus the calculation identifies a nonadditive observable and its exact rival. The table needs no field dynamics. The [Lean challenge](RouteChallenge.lean) checks the polynomial identity for arbitrary rationals, cancellation of arbitrary endpoint-additive functions and the actual four-bin preparation. The volume integral, ray law and log-density derivations above are mathematical arguments outside Lean.

From the checkout root run `lake build`, `lake env lean reviews/2026-12-04/RouteChallenge.lean` and `python3 reviews/2026-12-04/route_check.py`. The independent finite calculation checks disk integration against triangle centroids on 136 cells, the reflection minimum on a rational grid, the pairing formula on 2,380 rectangles, and the log integral numerically. [Run receipt](receipt/manifest.json)

## What this adds to the live setpoint test

The parallel setpoint candidate at `e8fd4de` uses boundary pads, a two-mode projection, a calibrated clock and coherent send/receive windows. The shared-pad later/earlier power ratios separate the original cone and flat fixtures even with unknown constant gain. A homogeneous flat fixture with an additional freedom in the inward profile matches the cone's response after gain calibration. Independent execution of its exact and quadrature programs reproduced the two-pad ratios 0.539187065 (cone), 0.536434471 (original flat), and 0.539187065 (deformed flat). This narrows the earlier conjecture about a self-return beating homogeneous flat. One flat fit loses; a stronger homogeneous fit ties. The ray flight above is a different experiment from the carrier and window times of this two-mode system. [Setpoint protocol at the tested revision](https://github.com/WILLxORxBILLY/obelisk-v5/blob/e8fd4de/arena/shared_setpoint/surface-terminals.md)

For any linear time-invariant two-mode model with equal $H$ and surface matrices related by $C_f=D C_c$ after a common mode-basis choice, every impulse-response matrix satisfies $C_f e^{-iHt}C_f^*=D C_c e^{-iHt}C_c^*D^*$. A constant pad calibration can absorb $D$. Changing the pulse, delay or subsequent adaptive choice alone then cannot separate the models with that access. A discriminating extension would need independently constrained profile data or an additional accessible spatial mode or pad shape whose boundary functional lies outside that equivalence. The inverse-problem references specify much richer operator data. [Literature and hypotheses](literature.md)

**A discriminating extension was run.** Keeping the transmitter fixed, use two small receiver masks inside the shared pad with a calibrated relative gain. The cone and both previously fitted homogeneous flat profiles give disjoint rim-to-center ratios. Giving each mask its own unknown gain restores the ambiguity for the stronger flat fixture. [Frozen contract, bounds and rival](aperture.md)

The v5 toolchain remains pinned to Lean 4.34. The upstream comparator documents that its integrated Lake commands first shipped in 4.35. A separate challenge can nevertheless be compiled today. Our route challenge tests one actual v5 preparation and two rational identities; it has the same kernel trust boundary as the rest of this build. The Riemann repository illustrates an external comparison with five declarations, an axiom allowlist and an additional checker. No v5 migration or external proof judgment was run. [Upstream comparator](https://github.com/leanprover/comparator/blob/865edc14486c3388e9225daa971da8e157488c3e/README.md) · [Example challenge](https://github.com/leanprover-community/riemann-hypothesis/blob/cbaf684da09e3d5ed1d7e06baad606e254ade63b/Challenge.lean) · [Pinned configuration](https://github.com/leanprover-community/riemann-hypothesis/blob/cbaf684da09e3d5ed1d7e06baad606e254ade63b/comparator.json)

An independent referee constructed a stronger homogeneous flat rival after the split-pad forecast. A second slope in the common angular profile fits **even the calibrated ratio** while preserving the earlier two-mode transfer up to its original fixed gains. The candidate discriminates the two fixed-profile controls. To infer the geometry from it one must independently constrain the prepared profile. [Construction and exact existence bracket](aperture-rival.md)
