# Track 3: what holds a field together, what empties the top point, and a turning absorber

Checked numbers show the arithmetic is right; they do not show that any model here is Will's theory. Everything here is candidate mathematics; nothing is adopted.

Agent-written scratch of 2026-11-14, unfiled, outside the repository, revised after independent review (two arithmetic reviews and one premise review).

**Three notes before anything else.**
- *Shadow.* Section V4 compares a number with the "Shadow" band. Shadow is the agents' reading of a what-if of Will's (2026-11-10: "what if we consider each cell itself to actually be a cone unto itself? ... and the region of the surface that its shadow casts to be the boundaries of its interpretation") as a landing of a place's sending over the stretch between its two cast points. It is not a ruling. It departs from W-100's "reach two points on the cone" and from W-098's even split, which the Two-points landing encodes. The Shadow band itself is given by another piece and is not rebuilt here.
- *The inside of the cone.* Part A's "inside" cases put a field inside the cone on purpose. What is inside the cone is not ruled; it is Will's point of meaning, and nothing here decides it.
- *Regions.* With D the depth below A and r the distance from the centre line, the records' outside part is 0 ≤ D ≤ r ≤ 1: between the cone's surface and the flat plane through A, out to the wall r = 1. The first version used, without saying so, the whole region outside the cone, including everything above A. That region is called here **the full complement**. Every outside result below says which of the two it is about.

## In plain words

**What holds.** A wave left on its own in open space does not stay in one place, and a still lump of field does not keep its size. In the one wave equation studied in Part A, with an attraction that weakens when the field gets dense, lumps do hold together, with or without a turn round their centre. What holds them is a conserved amount kept below the band of free waves, together with that weakening attraction. Turning round the centre is not what holds them there. A lump that does not turn survives a disturbance that breaks a turning lump apart at the lower frequency tried. Turning does two other things: it empties the centre line, and it sets the order of the faint tail outside. For the top point of the cone, in the picture where a standing wave meets the cone as a wall, the lowest wave is empty at the top point exactly when it turns, or when some wall through the top point holds the field at zero. That wall can be the cone's surface or, in the records' outside part, the flat plane through the top point. The shape of the cone alone, with zero slope on every wall through the top point, leaves the field level and largest at the top point. In Part B, a body that soaks up waves in its own turning frame sends back more than it receives for every wave that winds round it more slowly than it turns. The extra is paid for by its spin, while it still warms in its own frame. A partial mirror round it that returns enough of the wave then lets a winding pattern grow once the rotation passes a definite rate. For the two less reflecting mirrors tried, that rate makes the body's surface move faster than the wave, outside the range where this slow-turning model is a fair reading; only the two most reflecting mirrors tried keep it slower.

**What failed.** Four claims of the pasted brief fail as stated. First, "winding stabilises a self-bound core" is false in the model studied, though it is not refuted in general. Second, the brief says the turning barrier plus the cone's shape forces the field to vanish at the top point, derives Will's sentence about the top point, and matches the Shadow peak from first principles. That is wrong: the shape alone does not empty the top point; turning or a zero-value wall does, and those are hypotheses a model can satisfy, not things it derives; the peak position moves with choices nothing of Will's fixes. Third, "a once-smooth field with winding vanishes like the power set by the winding" is false. Fourth, the brief's sign for the absorbing boundary is the emitting sign. The first version of this work also overstated four things, and each is corrected here:
- it said that under a zero-value surface "what crosses the surface grows without bound toward the top point, the opposite of a vacuum", but nothing crosses a zero-value wall, and the field vanishes at the top point there;
- it listed too few ways to empty the top point;
- it said rotation is "ruled out" for the records' trunk;
- it said a turning model gives "no lasting lit state", from one run.

**What is open.** Where between the two frequencies tried the turning lump changes from breaking up to surviving. The exact problem of a cone that is denser inside. Whether a turning cone has a lasting lit state when its spin is driven, or when the wave is not linear. Whether rotation acts on the records' switch once the records have the variables it would need. Which of these pictures, if any, is Will's.

## Table of claims

Part A ids are V1 to V5; Part B ids are Z1 to Z5. "Region" is stated wherever the cone appears.

| id | statement (one line) | status | picture | checks |
|---|---|---|---|---|
| V1a | Rellich: a free Helmholtz solution outside a ball that is square-integrable there is zero | cited standard theorem; illustration checked | wave field; no cone | V1-REL |
| V1b | Derrick: E(lam) = lam^(2-n) T + lam^(-n) U; at n = 2 a static solution has U = 0 (vacuum if V >= 0); at n >= 3 a stationary point is unstable to scaling | cited standard; scaling and second variation checked | static field; no cone | V1-DER-n2, V1-DER-n3, V1-DER-2ND |
| V2a | 2D cubic-quintic equation: nodeless self-bound states exist for m = 0, 1, 2 at every beta tested in (0, 3/16), core r^abs(m), tail K_m(sqrt(beta) r) | checked (existence numerical); tail and core laws proved | Schrodinger-type wave field; dense core self-formed; no cone, no wall | V2-RES, V2-CORE, V2-TAIL, V2-POH, V2-NEH |
| V2b | the conserved-norm term beta N is what lets these states evade Derrick (Pohozaev) | proved and checked | same | V2-POH |
| V2c | winding alone binds nothing (linear equation); pure cubic is marginal (N independent of beta) and the wound state collapses on a time of a few multiples of 1/beta | proved (linear); checked (cubic, beta = 0.5 and 0.25) | same | V2-CUBIC-SCALE, V2-NEG-CUBIC, V2-NEG-CUBIC-SCALE, V2-NEG-TOWNES |
| V2d | "winding stabilises a self-bound core" | **refuted for this model** (m = 1 breaks up at beta = 0.05 while m = 0 survives; m = 1 survives at beta = 0.16); not refuted in general | same | V2-EVO-*, V2-NEG-WIND |
| V2e | in this model, what binds is the conserved amount below the free-wave band plus attraction that saturates; other model classes bind by other means | conditional on this one equation (proved identity plus checked runs) | same | V2-POH, V2-NEG-CUBIC |
| V3a | a single-valued continuous field with winding m not 0 is zero on the whole axis; C^k with k >= abs(m) gives O(r^abs(m)) | proved | bare topology (any field) | V3-TOPO-LEMMA |
| V3a-neg | "C^1 with winding m vanishes like r^abs(m)" | **refuted** ((x+iy)^3/r) | bare topology | V3-NEG-C1 |
| V3a-sharp | C^1 forces only O(r) for abs(m) = 1 and only o(r) for abs(m) >= 2, nothing faster (r^1.1 e^(3 i phi) is C^1); the r^abs(m) law needs abs(m) derivatives or an equation | proved; counterexample checked | bare topology | V3-NEG-C1-SHARP |
| V3b | exponents nu at A: inside, and full complement (first version's "outside"), zero value or zero slope, m = 0, 1, 2 | proved (nu = 0, nu = 2 cases); checked by three methods | wave field, standing waves; cone as a wall; **inside / full complement** | V3-NU-AGREE, V3-NU-SL, V3-NU-EXACT, V3-NU-ID, V3-FD-EXP |
| V3b-rec | exponents nu at A in the records' outside part 0 <= D <= r <= 1, with a condition on the plane through A (zero value or zero slope) | proved (nu = 0 and nu = 2 cases); checked by three methods | same; **records' outside part** | V3-NU-SL, V3-NU-EXACT, V3-NU-ID, V3-FD-EXP-REC |
| V3c | the cone's geometry alone forces the field to vanish at A | **refuted** (m = 0, zero slope on every wall through A: field level and largest at A; inside, full complement and records' outside part) | same | V3-NEG-GEOM, V3-NU-N0 |
| V3e | lowest mode: A is empty exactly when m is not 0 or some wall through A carries a zero-value condition; any field without the level angular part is also empty at A. W-099's "strict vacuum", read as zero field at A (an agent's reading), is a hypothesis these models can satisfy, not a result they derive | proved (Rayleigh quotient); checked in all 24 cases | same | V3-EMPTY-IFF, V3-EMPTY-NOWIND, V3-EMPTY-NOWIND-FD, V3-EMPTY-MODE |
| V3d | "nothing moves into A" holds for every mode (flux through a small sphere tends to 0), so it does not tell modes apart | proved | same | (proof only) |
| V4a | peak position along the surface: 36 cases on the records' regions (inside 6, records' outside part 12, each with the records' closure and with a cap closure) and the first version's 24 (labelled full complement) | checked | same | V4-CAP-ROOT, V4-CAP-INDEP, V4-FLAT-CONV, V4-REC-INDEP (added after the recheck), V4-SPREAD |
| V4b | zero-value surface, m = 0: nothing crosses the wall and the field vanishes at A; the wall slope squared grows toward A like R^(-1.07) in the full complement, but tends to 0 in the records' outside part (R^0.86 with a zero-slope plane, R^4.92 with a zero-value plane). m = 0 with zero slope on every wall through A peaks at A | proved and checked | same | V4-WALL-EXP, V4-WALL-FORMULA, V4-NEG-N0 |
| V4c | the overlap with the Shadow band is a derivation | **refuted** as a claim of derivation (9 of 18 records' cases with the records' closures overlap, 3 of 18 with caps; the position is set by choices; two pictures) | mixes two pictures, so no conclusion | V4-SPREAD |
| V5a | guided-mode condition J_m inside, K_m outside; cutoff V_c(0) = 0, V_c(m) = first zero of J_(m-1); m = 0 decay rate q ~ 2 exp(1/4 - gamma) exp(-2/V^2) | proved and checked | wave field; cone as a denser region of the same field | V5-CHAR-FD, V5-CUTOFF, V5-m0 |
| V5b | on the tapered core, every m >= 1 mode is cut off near A; m = 0 is never cut off but spreads without bound as D -> 0 | conditional (local-mode approximation, which a 45 degree taper does not satisfy) | same | V5-m0, V5-CUTOFF |
| Z1.1 | under exp(i(m phi - omega t)) the absorbing condition is U'(a) = -i beta (omega - m Omega) U(a); the brief's "+i" emits at rest, and with beta = 1 it is ill-posed (reflected share unbounded in frequency) | proved and checked; brief's sign refuted | wave; turning absorber (boundary) | Z1-BC-NEG, Z1-BC-NEG-UNB |
| Z1.2 | closed form abs(R_m)^2 = (A - 4g/(pi x))/(A + 4g/(pi x)) | proved and checked | same | Z1-BC-a |
| Z1.3 | abs(R_m)^2 - 1 has the sign of m Omega - omega; exactly 1 at omega = m Omega; m = 0 never amplifies | proved (uses Nicholson, cited) and checked | same | Z1-BC-b, b2, d, e, f |
| Z1.4 | flux identity 1 - abs(R)^2 = (pi a beta/2)(omega - m Omega) abs(psi(a))^2 | proved and checked | same | Z1-BC-c |
| Z1.5 | thin damped layer: same sign rule | proved and checked | wave; turning absorber (layer) | Z1-L-a, Z1-L-b |
| Z1.6 | wave packets in time: energy out over energy in > 1 exactly on the amplifying side | checked | same | Z1-TD-a, b, c, five Z1-TD-m runs |
| Z2.1 | budget dE/dt = Omega dL/dt - Q, Q >= 0 is heat made in the body's own frame | proved and checked | same | Z2-TD-a, Z2-TD-b |
| Z2.2 | angular momentum m/omega per unit energy; lab-frame power into the body = (omega/(omega - m Omega)) times heat | proved and checked | same | Z2-TD-c, Z2-TD-d |
| Z3.1 | cavity frequencies are the roots of D(omega) = 0; where H1'(x_a) + i g H1(x_a) and H2'(x_b) - i eta H2(x_b) are not zero, this is R_m rho_b = 1 | proved | wave; turning body plus answering outside | (algebra) |
| Z3.2 | body at rest with a passive reflector: no growth | proved and checked | same | Z3-a |
| Z3.3 | onset at a definite rotation for a reflector that returns enough (checked at eta = 0.05, 0.1, 0.2 and 0.5); top frequency real and below m Omega_c there; time-domain growth equals Im omega | checked | same | Z3-c-m1, Z3-c-m2, Z3-d, Z3-d-conv, Z3-e |
| Z3.4 | more return lowers the onset rotation; at eta >= 0.2 the onset surface speed exceeds the wave speed | checked (four values) | same | Z3-f |
| Z3.5 | m = 0 cavity frequencies do not depend on Omega | proved and checked | same | Z3-b |
| Z3.6 | in one run with a free rotor and nothing driving its spin, the rotor slows below Omega_c and the wave dies away; a driven rotation was not studied | checked (one run) | same, plus a free-rotor law | Z3-g |
| Z4.1 | stack of discs, one Omega: a mode is amplified at every height or at none | corollary of Z1.3; checked by the direct solve at 1182 heights | wave; cone as a stack of turning cylinders | Z4-b |
| Z4.2 | near A: abs(R_m)^2 - 1 ~ -2 pi g x (m = 0), ~ -8 pi g x^(2m+1)/((m!)^2 4^m) (m >= 1) | proved (leading order) and checked | same | Z4-a |
| Z4.3 | slow turning: largest gain ~ 8 pi beta (mV - x*) x*^(2m)/((m!)^2 4^m) | proved (leading order) and checked | same | Z4-c |
| Z5.1 | **restated**: the trunk as encoded has no resolution round the axis, no phase and no rotation, so rotation cannot appear in it as encoded. Averaging a linear field round the axis keeps only its level part, on which the rotation drops out (proved). Ring totals of non-negative or nonlinear quantities collect every winding and do respond to rotation (checked). "Ruled out" holds only if the trunk's amounts are read as round-the-axis averages of a linear field, an agent's reading | proved (linear part); checked (ring totals) | bare linear algebra on the angle, and the wave picture | Z5-OP, Z5-a, Z5-NEG, Z5-RING |
| Z5.2 | "rotational amplification governs the trunk's threshold near 2.95" | **not established**; not ruled out by the round-the-axis argument | n/a | Z5-RING |

# Part A. What holds a field together in open space, and what empties it at A

## V1. The two no-go theorems (picture: a field moving like a wave, or a still field; no cone)

**Picture.** Before: a ripple sent out into empty open space. After: it has spread out for ever. No wave left on its own stays put, because its far-off part never dies away fast enough to add up to a finite amount. A still lump of field is no better: shrinking or swelling it always changes its energy in a way that does not let it rest at the size it has.

**Rellich (cited as standard; not re-proved).** Let n >= 2, k > 0 real, and let u solve Laplacian u + k^2 u = 0 in {abs(x) > R0}. If u is square-integrable there, then u = 0 there. Hypotheses: real k (no loss or gain), constant coefficients outside a bounded set, a linear equation. *Check V1-REL* illustrates why: an outgoing free wave in 2D has r abs(H_m(k r))^2 tending to 2/(pi k), so the integral of abs(u)^2 r dr grows linearly with r.

**Derrick (cited as standard; scaling re-checked).** For a static scalar field with E[phi] = integral of (1/2)abs(grad phi)^2 + V(phi) over R^n and finite energy, phi(lam x) has E(lam) = lam^(2-n) T + lam^(-n) U. A static solution makes E'(1) = 0: (2 - n) T = n U. For n = 2 this forces U = 0, so **with a non-negative potential** the field sits in the vacuum: no static lump exists. For n >= 3 it forces U = (2 - n) T / n < 0, and then E''(1) = 2(2 - n) T < 0: a stationary point exists only as one that is **unstable to shrinking or swelling**. *Checks V1-DER-n2, V1-DER-n3* confirm the scaling law by direct quadrature (to 2e-16); *V1-DER-2ND* confirms the second-variation algebra with exact fractions.

**Ways each is evaded.**

| escape | evades | used by |
|---|---|---|
| time-periodic phase exp(i beta t) with a conserved amount N; beta > 0 puts the state below the free-wave band, so outside the core the equation is Laplacian u - beta u = 0 (decaying K_m) | Rellich and Derrick | V2 |
| nonlinearity (self-interaction) | Rellich | V2 |
| a denser region: higher wave number inside a core | Rellich | V5 |
| walls (zero-value or zero-slope conditions) | Rellich | V3, V4 |
| loss or gain, extra fields (gauge fields), higher-derivative terms, n = 1 | Rellich, Derrick | not used here |

Winding is not on this list. Winding alone adds the term m^2/r^2 > 0, which pushes the field away from the axis. The operator stays non-negative, so winding alone gives no bound state (V2c).

## V2. A self-bound state in one equation (picture: a field moving like a Schrodinger wave; the core is a self-formed denser region; no cone, no wall)

**Picture.** Before: a ring-shaped lump of field turning once round its centre, with nothing round it to hold it. After, low frequency: within about sixty time units the ring breaks into separate lumps. After, high frequency: the ring keeps its shape. A lump that does not turn, with the same disturbance and the same low frequency, also keeps its shape. So in this equation the turning is not what holds the lump together. The turning makes the centre empty, and at the low frequency it goes with the ring tearing apart.

**Scope (premise review finding 4, and the orchestrating session's directive).** Everything in V2 is about one equation: the two-dimensional cubic-quintic equation below. In it, winding is not what binds: the unwound state binds and survives a disturbance that breaks the wound state at the lower frequency. What binds there is the conserved amount below the free-wave band together with an attraction that saturates. No general statement of "what binds" is made. In other model classes other things bind or protect a lump: a denser region (V5), walls (V3, V4), gauge fields, or topology in models where winding cannot unwind. The brief's sentence "winding stabilises a self-bound core" is refuted for this model, not in general.

**Equation.** i psi_t + Laplacian psi + abs(psi)^2 psi - abs(psi)^4 psi = 0 in 2D, conserving N = integral of abs(psi)^2 and H = integral of abs(grad psi)^2 - abs(psi)^4/2 + abs(psi)^6/3. Stationary states psi = exp(i beta t) R(r) exp(i m phi) solve R'' + R'/r - m^2 R/r^2 - beta R + R^3 - R^5 = 0.

**Core law (proved).** The point r = 0 is a regular singular point with exponents +m and -m. Regularity picks R = a r^abs(m) (1 + c2 r^2 + ...), with c2 = (beta - a^2 + a^4)/4 for m = 0 and c2 = beta/(4(m + 1)) for m >= 1 (for m >= 1 the cubic term is of order r^(3m), which first reaches the coefficient of r^(m+4)). *V2-CORE*: the law holds to 2.5e-8 at r = 0.05 and the remainder shrinks like r^4 (ratio 16.0). The reviewer fitted c2 from the solution independently: 0.0062496 against 0.00625 (m = 1, beta = 0.05).

**Tail law (proved).** Where R is small, R'' + R'/r - (m^2/r^2 + beta) R = 0, whose decaying solution is K_m(sqrt(beta) r); finite N excludes I_m. *V2-TAIL*: R/K_m is constant beyond the core to 9e-7. The reviewer's R/K_(m+1) has spread 2e-2 to 6e-2, so the order is pinned.

**Other checks.** V2-RES (centred-difference residual 1.6e-6, second order, ratio 3.80); V2-POH (Pohozaev identity integral of (beta R^2 - R^4/2 + R^6/3) = 0 to 3e-7); V2-NEH (Nehari to 6e-7); V2-NSLOPE (dN/dbeta > 0 at every beta tested: the Vakhitov-Kolokolov sign, which rules out collapse-type instability but not breaking into pieces).

**Why the conserved amount binds (proved).** Rescaling R(x) to R(lam x) leaves the gradient term unchanged in 2D and scales the rest by lam^(-2), so a stationary state needs integral of (beta R^2 - R^4/2 + R^6/3) = 0. With beta > 0 the positive beta N term is what balances the attraction: the Derrick escape in exact form.

**Pure cubic (drop the quintic).** R_beta(r) = sqrt(beta) R_1(sqrt(beta) r) exactly, so N does not depend on beta: 11.7009 for m = 0, 48.2984 for m = 1 (V2-CUBIC-SCALE). The family is marginal. The equation is scale invariant, so any collapse time scales like 1/beta. The perturbed m = 1 state collapses at t = 4 for beta = 0.5 and at t = 8 for beta = 0.25: t times beta = 2.00 in both (V2-NEG-CUBIC, V2-NEG-CUBIC-SCALE). The reviewer's own code gives t = 2 at beta = 1 and t = 14 at beta = 0.25 with a 0.1% perturbation and no noise. So "within a few time units" in the first version is corrected to "within a few multiples of 1/beta, longer for a smaller disturbance".

**Evolution in time.** Split-step Fourier (Strang), 256 by 256 periodic grid; start = stationary state times (1 + 0.02 cos 2 phi) plus smooth noise of 1% of the peak (fixed seeds). Norm conserved to 2e-12 (V2-EVO-NORM), energy to 5e-5 (V2-EVO-ENERGY), energy error falling like dt^2 (V2-EVO-CONV), unperturbed state stationary to 1.7e-4 (V2-EVO-STAT).

| run | outcome |
|---|---|
| cubic-quintic m = 1, beta = 0.05, two seeds | breaks up: asymmetry 0.77 by t = 150 |
| cubic-quintic m = 1, beta = 0.16, two seeds | survives: asymmetry at most 0.015 to t = 250 |
| cubic-quintic m = 0, beta = 0.05 | survives: asymmetry at most 0.016 to t = 250 |
| pure cubic m = 1, beta = 0.5 and 0.25 | collapses: peak above 4 times by t = 4 and t = 8 |
| pure cubic m = 0, amplitude x1.02 / x0.98 | collapses by t = 7 / spreads away |

The reviewer reran every verdict with an independent split-step code at other grids, boxes, time steps, perturbation sizes and shapes, with an absorbing layer, and up to t = 400; every verdict held, and m = 1 at beta = 0.10 also breaks up. The frequency at which m = 1 changes from breaking up to surviving lies between 0.10 and 0.16 and is OPEN. Nothing here shows m = 2 behaviour, and t = 400 is not "for ever".

**Linear equation, winding only (proved).** -Laplacian with any m has no square-integrable eigenfunction; for energy -beta < 0 the regular radial solution is I_m(sqrt(beta) r), which grows.

## V3. Empty at A

### V3a. Topology (picture: bare topology; any field with winding, any dynamics, no cone needed)

**Picture.** Before: a field that turns m times as you go once round the centre line. After: on the centre line itself it cannot point any one way, so it must be zero there, along the whole line, through A and through the inside of the cone alike. How fast it goes to zero near the line is not set by the turning alone; it also needs smoothness or an equation.

**Statement and proof.** Let psi(r, phi, z) = f(r, z) exp(i m phi) be continuous and single valued with m not 0. On the axis the value cannot depend on phi, so f(0, z) = 0 for every z: the whole axis, A included. Let psi be C^k near the axis. Taylor's theorem gives psi = P_k + o(r^k), with P_k a polynomial of degree at most k, and with C^k for k >= abs(m) also psi = P_(abs(m)-1) + O(r^abs(m)). A polynomial of degree d contains only exp(i l phi) with abs(l) <= d. Projecting onto exp(i m phi) over a circle:
- if k >= abs(m), then f = O(r^abs(m));
- if k < abs(m), then f = o(r^k).

The second case is sharp: r^(k+e) exp(i m phi) with 0 < e and k + e < abs(m) is C^k, since its derivatives of order up to k are homogeneous of positive degree and tend to 0. For k = 1 this gives: winding 1 forces O(r) (sharp, x + i y); winding 2 or more forces only o(r). For a solution of a second-order elliptic equation of the kinds here, Frobenius gives exactly r^abs(m) (V2-CORE). *V3-TOPO-LEMMA* checks the projection step.

**Refuted as stated:** "C^1 with winding m vanishes like r^abs(m)". Counterexample (x + i y)^3/r = r^2 exp(3 i phi) (V3-NEG-C1). The first version's correction, "a C^1 field with winding 3 can vanish only like r^2", was itself wrong (arithmetic review F4): r^1.1 exp(3 i phi) is C^1 and |psi|/r^2 is unbounded. *V3-NEG-C1-SHARP*: its gradient size at r = 1e-2, 1e-3, 1e-4 is 2.0161, 1.6014, 1.2721, matching the exact r^0.1 sqrt(1.1^2 + 9), and |psi|/r^2 = 3981 at r = 1e-4. The reviewer's suggested wording "C^1 forces only o(r) whatever abs(m) is" is not taken over as worded: for abs(m) = 1, x + i y is C^1 and not o(r).

### V3b. Geometry (picture: a field moving like a wave, standing waves of the Helmholtz equation; the cone as a wall with a zero-value or a zero-slope condition)

**Picture.** Before: a standing wave set up in the inside of the cone, or in the records' outside part between the surface and the flat plane through A, or (first version) in the whole complement. After: near the top point the wave's strength grows like a power of the distance from A. If the power is zero, the wave is level at A and not empty. The power is zero in exactly one situation: no winding, and zero slope on every wall that passes through A.

**Statement.** In spherical coordinates centred at A, with theta measured from the downward axis: the inside is theta < 45 degrees; the records' outside part is 45 < theta < 90 degrees (the plane through A is theta = 90); the full complement is theta > 45 degrees. Separable solutions are j_nu(k R) P(theta) exp(i m phi), with P solving the associated Legendre equation of degree nu, regular on the axis where the axis belongs to the region, and with P = 0 (zero value, D) or P' = 0 (zero slope, N) on each wall. The density near A goes like R^(2 nu).

Inside and full complement (first version's table; "outside" there is the **full complement, not the records' outside part**):

| lowest nu | zero value, inside | zero slope, inside | zero value, full complement | zero slope, full complement |
|---|---|---|---|---|
| m = 0 | 2.547899 | **0** | 0.463099 | **0** |
| m = 1 | 4.405329 | 2 (exact) | 1.245077 | 0.857168 |
| m = 2 | 6.138763 | 3.633239 | 2.136567 | 1.874254 |

Records' outside part 0 <= D <= r (new; condition on the surface, then on the plane through A):

| lowest nu | surface D, plane D | surface D, plane N | surface N, plane D | surface N, plane N |
|---|---|---|---|---|
| m = 0 | 3.462023 | 1.430475 | 1.695330 | **0** |
| m = 1 | 3.611785 | 1.695330 | 2 (exact) | 0.721788 |
| m = 2 | 4.030841 | 2.344749 | 2.743149 | 1.775613 |

These agree with the reviewer's independent finite-difference values (3.46202, 1.43047, 1.69533, 0, 3.61178, 1.69533, 2.00000, 0.72179, 4.03084, 2.34475, 2.74315, 1.77561).

**Proofs.**
- *nu = 0 is lowest exactly when m = 0 and every wall through A has zero slope.* nu(nu + 1) is the Rayleigh quotient of (P'^2 + m^2 P^2/sin^2 theta) sin theta over P^2 sin theta, which is zero only if P is constant and m = 0. A non-zero constant satisfies a zero-slope condition and violates a zero-value one.
- *Exact nu = 2:* P = sin(theta) cos(theta) (m = 1) has P' = cos 2 theta = 0 at 45 degrees and P = 0 at 90 degrees. It is the lowest mode both inside with a zero-slope surface and in the records' outside part with a zero-slope surface and a zero-value plane.
- *Derivative identity:* the theta-derivative of an m = 0 solution solves the m = 1 equation. So the second m = 0 zero-slope exponent equals the m = 1 zero-value exponent: 4.405329 inside, 1.245077 in the full complement, and 3.611785 in the records' outside part with zero slope on both walls (m = 1, zero value on both). In the records' outside part, the m = 0 exponent with surface N and plane D equals the m = 1 exponent with surface D and plane N (1.695330). This uses Q' + cot(theta) Q = -nu(nu + 1) P, which vanishes at theta = 90 degrees.

**Checks.**
- V3-NU-AGREE: angular ODE shooting against roots of scipy's Legendre function, to 1e-10 (inside, full complement).
- V3-NU-SL: for all 24 cases, including the three nu = 0 cases, the tabulated exponent equals the lowest eigenvalue of a finite-difference Sturm-Liouville solve, to 1.2e-7. This replaces the first version's nu = 0 check, which could not fail.
- V3-NU-N0: in the three all-zero-slope m = 0 cases the lowest eigenvalue is 0 to 7e-9 and the eigenvector is constant to 3e-11.
- V3-NU-EXACT, V3-NU-ID: the exact cases and the identity, to 1e-8 or better.
- V3-FD-EXP: a 2D finite-difference eigenvalue computation in the (r, D) half-plane fits the exponent near A along a ray. Inside (flat base D = 1, zero value) and full complement (box r <= 1, abs(D) <= 1, zero value): agreement within 0.036 at h = 1/160. V3-FD-EXP-REC does the same in the records' outside part (wall r = 1, zero value; stated plane condition): agreement within 0.0051.
- V3-NEG-GEOM: in the three all-zero-slope m = 0 cases the computed field at A is its maximum: 1.000, 0.9998, 1.000.

### V3e. What empties A, and W-099

**Picture.** Before: an empty top point, and a question of what makes it empty. After: either the field turns round the centre line, or some wall through the top point holds the field at zero. That wall can be the cone's surface or the flat plane through the top point. Or the field is a shape that has no level part round the top point. The cone's shape on its own does none of these.

**Statement (proved above; checked in all 24 cases).** In this wave-and-wall picture, for the lowest mode, A is empty if and only if m is not 0, or some boundary through A carries a zero-value condition. In the records' outside part that boundary can be the cone surface or the plane through A. *V3-EMPTY-IFF* checks the classification in all 24 cases. A is also empty for any field chosen without the level angular part: the second m = 0 zero-slope mode has nu = 4.405, 1.245 and 3.612 in the three regions (*V3-EMPTY-MODE*). The first version's list ("winding, or a zero-value surface") was too narrow. In the records' outside part, with no winding, a zero-slope surface and a zero-value plane, nu = 1.695 > 0 (*V3-EMPTY-NOWIND*), and the computed mode is zero at A (*V3-EMPTY-NOWIND-FD*). Geometry alone, with zero slope on every boundary through A, leaves the field level at A (V3c).

**What this says about W-099 (premise review finding 16).** W-099 is pasted text recorded as a distinction: "The receiving surface runs all the way up to A as a punctured cone (L1 > 0 approaching 0 with no arbitrary cutoff distance), while the top point A itself (L1 = 0) remains the strict vacuum state that nothing lands on or moves into." Reading "strict vacuum" as zero field at A is an agent's reading. Under that reading, a model here satisfies W-099 when it is given winding, a zero-value wall through A, or a field without the level part. Each of these is a hypothesis the model can be given; none is derived from the cone. So W-099 is a hypothesis these models can satisfy, not something they derive. "Punctured cone" in W-099 is about the receiving surface running all the way up to A; it is not read here as a shape of a field near A. The pasted sentence uses "L1" in a sense the approved text does not give it, and that is unresolved. "Nothing moves into A" holds for every mode, even nu = 0 (V3d), so that clause does not tell modes apart. Winding also empties the whole axis, including the centre line inside the cone, which W-099 does not say.

**V3d (proved).** The flux of any quantity bilinear in u and grad u through a sphere of radius eps round A is at most 4 pi eps^2 sup abs(u) abs(grad u) = O(eps^(2 nu + 1)). This tends to 0 for every nu >= 0, and holds for separable modes.

## V4. Where the field peaks along the cone (picture: same as V3b, the cone as a wall)

**Picture.** Before: a standing wave, and a question of where along the slanted surface it is strongest. After: that depends on the turning, the surface condition, the condition on the plane through A, and how the region is closed. With no turning and zero slope on every wall through A it is strongest at A itself; so is the wall slope in the full complement with no turning and a zero-value surface. Otherwise the peak sits anywhere from about a fifth to about seven tenths of the way down on the records' regions, and from about a sixth in the full complement.

**Method.** The surface quantity is abs(u)^2 on a zero-slope surface. On a zero-value surface it is (du/dn)^2 just off the surface, since u is zero on the surface. **Nothing crosses a zero-value wall:** the flux Im(conj(u) du/dn) vanishes there because u = 0. (du/dn)^2 is only the size of the slope. The position is the fraction rho of the way from A to the rim.

Closures, each a choice that nothing of Will's fixes (arithmetic review F9):
- *Records' closures* (the records' regions themselves): inside, a flat base D = 1 with a zero-value condition; records' outside part, the wall r = 1 with a zero-value condition, plus the stated plane condition. Computed by 2D finite differences at h = 1/80, 1/160 and 1/240, with parabolic refinement of the peak.
- *Cap closure* (an alternative, not the records' region): a spherical cap at slant sqrt(2) with a zero-value condition, under both surface conditions. k sqrt(2) is the first zero of J_(nu+1/2), and the surface profile is J_(nu+1/2)(x)^2/x (zero slope) or J_(nu+1/2)(x)^2/x^3 (zero value).
- *First version's box* for the full complement: r <= 1, abs(D) <= 1, zero value.

Peak fraction, records' regions:

| case | records' closure (h = 1/240) | cap closure |
|---|---|---|
| inside, zero value, m = 0 / 1 / 2 | **0.386** / 0.512 / 0.579 | 0.508 / 0.644 / 0.708 |
| inside, zero slope, m = 0 / 1 / 2 | 0 (at A) / **0.494** / 0.591 | 0 (at A) / 0.580 / 0.676 |
| rec. outside, surface D plane D, m = 0 / 1 / 2 | **0.460** / **0.468** / **0.491** | 0.589 / 0.599 / 0.624 |
| rec. outside, surface D plane N, m = 0 / 1 / 2 | 0.225 / 0.277 / **0.362** | 0.306 / **0.376** / **0.484** |
| rec. outside, surface N plane D, m = 0 / 1 / 2 | **0.460** / **0.486** / 0.536 | 0.552 / 0.580 / 0.632 |
| rec. outside, surface N plane N, m = 0 / 1 / 2 | 0 (at A) / 0.325 / **0.463** | 0 (at A) / **0.410** / 0.560 |

Bold entries fall in [1/3, 1/2]. First version's full-complement entries (labelled "full complement, not the records' outside part"): box closure 0 (unbounded slope) / 0.158 / 0.325 (zero value) and 0 (at A) / 0.351 / 0.475 (zero slope); cap closure 0 / 0.237 / 0.455 and 0 / 0.438 / 0.569 (m = 0 / 1 / 2).

**Checks.**
- V4-CAP-ROOT: sampled cap peaks agree with the root of the derivative to 1.2e-6.
- V4-CAP-INDEP (new; arithmetic review F8a): every cap peak is recomputed from the field u(R, theta) = R^(-1/2) J_(nu+1/2)(kR) P(theta) itself. On a zero-value wall the normal slope is taken by a centred difference in theta, so no power of R is written by hand. Agreement is to 2.4e-6. The reviewer's independent code confirms the first version's 12 cap values to 5e-4.
- V4-FLAT-CONV: finite-difference peaks change by at most 0.0036 from h = 1/80 to 1/160 and 0.0012 from 1/160 to 1/240.
- V4-NEG-N0: in the three all-zero-slope m = 0 cases the peak is at A.
- V4-WALL-EXP (new; replaces a check that only tested a Bessel power): zero-value surface, m = 0. The wall slope squared is computed from the 2D finite-difference mode by a third-order one-sided difference along the outward normal. It grows toward A like R^(-1.072) in the full complement (predicted 2 nu - 2 = -1.074). It tends to 0 like R^0.867 in the records' outside part with a zero-slope plane (predicted 0.861), and like R^4.915 with a zero-value plane (predicted 4.924). The field vanishes at A in all three. V4-WALL-FORMULA keeps the old Bessel-power check, relabelled as formula consistency.

**V4b, corrected.** The first version said that outside, under zero value with no winding, "what crosses the surface grows without bound toward A, the opposite of a vacuum". That was wrong three ways. Nothing crosses a zero-value wall. The field vanishes at A there (nu = 0.463 > 0). And the growth of the wall slope happens only in the full complement, which includes the region above A. In the records' outside part the wall slope tends to 0.

**Comparison with Shadow (see the note at the top).** The reported Shadow lit-state peak (given, not verified here) is one third to halfway down.
- Records' regions with the records' closures: 9 of 18 cases fall in the band.
- Records' regions with the cap closure: 3 of 18.
- First version's 24 cases (inside and full complement): 6 of 24, as before.

Four cases are resolution-sensitive (within 0.01 of a band edge at h = 1/240): inside zero slope m = 1 (0.494); records' outside part surface N plane N m = 1 (0.325) and surface D plane D m = 2 (0.491); and the full-complement zero value m = 2 (0.325). So each count is uncertain by about one or two cases. On the records' regions with the records' closures the overlap is larger than the first version found: five of the six cases with a zero-value plane through A land in the band (none of the six does with the cap closure). That does not make it a derivation, for three reasons.
- The two models are different pictures: amounts landing along a stretch of surface, against a wave field with the cone as a wall. A number shared by two pictures does not carry one into the other.
- The position is set by choices that nothing of Will's fixes: winding, the surface condition, the plane condition and the closure. Over those choices it covers 0 to 0.71 on the records' regions (V4-SPREAD).
- A mid-cone peak is generic. Any profile that is zero at A and zero at the rim has an interior maximum, so "somewhere in the middle" carries little information.

## V5. A tapered guide (picture: a field moving like a wave; the cone as a denser region of the same field, wave number k1 inside larger than k0 outside)

**Picture.** Before: the inside of the cone carries waves a little more tightly than the outside, like a glass fibre whose core thins to a point at A. After: a wave that turns round the centre line is pushed out of the core some distance below A, where the core is too thin to hold it. A wave that does not turn is never pushed out, but as the core thins it leaks so far outside that in effect none of it is left in the core near A.

**Derivation (proved, for a uniform core of radius a).** u = U(r) exp(i m phi) exp(i b z); inside U = J_m(p r/a), outside K_m(q r/a), p^2 + q^2 = V^2 with V = a sqrt(k1^2 - k0^2). Matching gives p J_m'(p)/J_m(p) = q K_m'(q)/K_m(q). At cutoff (q -> 0), m >= 1 gives J_(m-1)(p) = 0, so V_c(1) = 2.4048 and V_c(2) = 3.8317. m = 0 has no cutoff, and for small V its root has q ~ 2 exp(1/4 - gamma) exp(-2/V^2).

**Checks.**
- V5-CHAR-FD: the matching condition agrees with a direct radial eigenvalue computation, second order, to 8.5e-8 after Richardson extrapolation.
- V5-CUTOFF: cutoffs 2.4048 and 3.8317.
- V5-m0 (tightened; arithmetic review F8b): the relative error of the asymptotic formula must fall as V falls and be below 0.5% at V = 0.5. Observed 3.70%, 0.60% and 0.26% at V = 1, 0.7 and 0.5, matching the reviewer's independent 3.57%, 0.59% and 0.26%. The core share falls from 0.17 to 1.5e-5. The first tolerance let a constant 5% off pass.

**On the cone (conditional).** With core radius D and Delta = sqrt(k1^2 - k0^2), mode m >= 1 is guided only where D > j_(m-1,1)/Delta in the local-mode approximation. That approximation needs the radius to change slowly; the cone's 45 degree sides change it at rate 1, so this is a heuristic. The exact 3D problem is not solved here (OPEN).

# Part B. A turning absorber, and whether it can govern the switch

**Picture throughout:** a field moving like a wave (scalar wave equation, speed 1) outside a round body of radius a. The cone is an absorbing body that turns at rate Omega about its axis. Nothing is spread as amounts and nothing fills cells. Fields are psi = Re[u(r, t) e^(i m phi)], with u = U(r) e^(-i omega t) and omega > 0. **"Absorbs" in Part B means heat made in the body's own (turning) frame.** The slow (Galilean) form of the body's frame is used: d/dt + Omega d/dphi, which on a mode is -i(omega - m Omega). A relativistic frame is not treated.

## Z1. The mechanism

**Picture.** Before: a body at rest that soaks up waves sends back less than it receives, whatever the wave. After: the same body, turning, sends back more than it receives for any wave that winds round it more slowly than it turns, while it still soaks up energy in its own frame. A wave that winds faster than the body turns is soaked up as before, and a wave that does not wind at all never notices the turning.

**Boundary condition (Z1.1).** A boundary that absorbs an incoming wave is psi_r = beta psi_t with beta > 0. In the body's frame it is psi_r = beta (psi_t + Omega psi_phi), that is U'(a) = -i beta (omega - m Omega) U(a). Under exp(i(m phi - omega t)) the factor is -i. With the brief's "+i", a body at rest has abs(R)^2 > 1 at every tested point, so it emits (Z1-BC-NEG, minimum 1.0116). With beta = 1 it is worse than emitting: the reflected share at rest grows without bound with frequency, 7.49, 1.56e3, 1.60e5 and 1.60e7 at x = 1, 10, 100 and 1000 (about 16 x^2; Z1-BC-NEG-UNB). The reviewer's time-domain runs blow up faster on finer grids. The "+i" condition is ill-posed.

**Closed form (Z1.2) and sign theorem (Z1.3).** With x = omega a and g = beta(1 - m Omega/omega), R_m = -(H2' + i g H2)/(H1' + i g H1). The Wronskian Im(H1' conj H1) = 2/(pi x) gives abs(R_m)^2 - 1 = -(8 g/(pi x))/abs(H1' + i g H1)^2. The denominator never vanishes, because abs(H^(1)_m)^2 is strictly decreasing (Nicholson, cited, checked on a grid by Z1-BC-f). So the sign of abs(R_m)^2 - 1 is the sign of m Omega - omega; it is zero exactly at omega = m Omega; for m = 0 it is negative. Checks: Z1-BC-a (4000 random points, 4.8e-13), Z1-BC-b (3942 of 3942 resolved points), Z1-BC-b2, Z1-BC-d, Z1-BC-e. The reviewer extended this to m from -4 to 5 and Omega from -3 to 4: 0 of 379 sign failures.

**Flux identity (Z1.4).** 1 - abs(R_m)^2 = (pi a beta/2)(omega - m Omega) abs(H2(x) + R_m H1(x))^2 (Z1-BC-c, 4.8e-10).

**Thin damped layer (Z1.5).** psi_tt + sigma(r)(psi_t + Omega psi_phi) = Laplacian psi gives 1 - abs(R)^2 = (pi/2)(omega - m Omega) integral of sigma abs(U)^2 r dr, so the same sign rule holds (Z1-L-a, Z1-L-b).

**Wave packets in time (Z1.6).** Energy out over energy in: 0.551 (m = 0, Omega = 3), 0.759 (m = 1, Omega = 1.5), **1.715** (m = 1, Omega = 6), 0.831 (m = 2, Omega = 0.75), **1.427** (m = 2, Omega = 3). Each equals the spectrally weighted abs(R)^2, and the per-frequency ratio converges at second order (Z1-TD-*). The reviewer's leapfrog gives 0.7587 and 1.7148, and fresh cases: m = 3, Omega = 1.2 amplifies (1.0218); m = -1, Omega = 6 absorbs (0.2125).

## Z2. The accounting

**Picture.** Before: what a body at rest does not send back, it keeps as heat. After: a turning body still makes heat in its own frame, never less than zero, but its spin is a second purse. A wave that winds more slowly than the body turns takes spin from it, and that spin pays for the heat and for the extra wave sent back.

**Z2.1 (proved, checked).** dE/dt = Omega dL/dt - Q, with Q = integral of sigma (psi_t + Omega psi_phi)^2 >= 0, the heat made in the body's frame (Z2-TD-a, residual 3.3e-4 of the incoming energy; Z2-TD-b, converging).

**Z2.2 (proved, checked).** A mode carries angular momentum m/omega per unit energy, and the lab-frame power into the body is (omega/(omega - m Omega)) times the heat. So when omega < m Omega the lab-frame power into the body is negative while the heat stays positive (Z2-TD-c; Z2-TD-d: heat 0.713 E_in against lab-frame power -0.715 E_in for m = 1, Omega = 6).

**What the energy sentence becomes here.** Will's sentence of 2026-11-11, entered into the approved text by W-095, reads: "whatever energy the cone doesn't reflect, it absorbs. and absorbed energy is work that then changes the interior structure". In this candidate model with the cone turning, "absorbs" is read as heat made in the cone's own frame, which is never negative. Read that way the sentence holds. It does not hold for lab-frame energy: the lab-frame energy not reflected is (omega/(omega - m Omega)) times the heat, which is negative when omega < m Omega. "Absorbed energy is work on the interior" splits into heat (Q) and work that changes the spin (Omega times the torque). This is a reading of the model, not of Will's sentence, which stays an open conjecture. Other pieces in this job read "absorbs" differently; the reading here is stated beside the sentence.

## Z3. From amplification to a switch

**Picture.** Before: a turning body in open space sends back a little extra and the wave leaves. After: a partial mirror round it sends part of that wave back. If the mirror returns enough, then once the rotation passes a definite rate, a pattern winding round the axis grows; below that rate it dies away.

**Model (candidate).** Body condition of Z1 at a = 1 with beta = 1; partial reflector at b = 6 with psi_r = -eta psi_t (eta = 1 matched absorber, eta -> 0 hard reflector).

**Z3.1 (proved).** The complex frequencies are the roots of D(omega) = (H1'(x_a) + i g H1(x_a))(H2'(x_b) - i eta H2(x_b)) - (H2'(x_a) + i g H2(x_a))(H1'(x_b) - i eta H1(x_b)). Where H1'(x_a) + i g H1(x_a) and H2'(x_b) - i eta H2(x_b) are not zero at the root, D = 0 is equivalent to R_m rho_b = 1 (arithmetic review finding 7; Nicholson's argument covers real omega only). The onset therefore needs abs(R_m rho_b) = 1 with a phase that fits.

**Z3.2 (proved, checked).** With Omega = 0 and eta >= 0 no pattern grows (energy argument; Z3-a, largest Im omega = -0.055).

**Z3.3 to Z3.5 (checked), eta = 0.2.**
- m = 1: Omega_c = 1.13806, omega_c = 0.83820 < m Omega_c, abs(R_1) = 1.502, abs(rho_b) = 0.666 (Z3-c-m1).
- m = 2: Omega_c = 1.06386 (Z3-c-m2).
- A time-domain cavity finds growth rate 0.02153 at 1.25 Omega_c against Im omega = 0.02154 (Z3-d, Z3-d-conv); decay at 0.95 Omega_c and growth at 1.05 Omega_c (Z3-e).
- m = 0 frequencies do not depend on Omega (Z3-b).

The reviewer's finite-difference eigenproblem gives Omega_c = 1.13813 and 1.06401.

**Z3.4, with its limits (arithmetic review finding 6).** More return lowers the onset: Omega_c a = 2.2531, 1.1381, 0.9763 and 0.6945 at eta = 0.5, 0.2, 0.1 and 0.05 (Z3-f). At eta >= 0.2 the onset surface speed exceeds the wave speed, outside the range where the slow form of "its own frame" is a fair reading. In the reviewer's sweep, eta = 0.7 and 0.9 need surface speeds between 3 and 5 and between 8 and 12. So the onset at a definite rotation is shown for a mirror that returns enough (eta <= 0.5), and the surface moves slower than the wave at eta = 0.1 and 0.05 (and, in the reviewer's sweep, at eta = 0); it is faster at eta = 0.2, so the crossing lies between eta = 0.1 and 0.2 and was not located. In this model the gain itself is unbounded in surface speed (reviewer: max abs(R_1)^2 = 8.7, 81, 375 and 1572 at V = 2, 5, 10 and 20).

**Z3.6 (one run).** In one run with a free rotor and nothing driving its spin (I = 50, m = 1, start at 1.3 Omega_c), the wave grows and the rotor slows from 1.4795 to 0.9468, between omega_c and Omega_c. The wave energy peaks as the rotation passes Omega_c (within 0.4%) and then decays to 4e-9 (Z3-g). A driven rotation, a different rotor law, and a wave that is not linear were not studied. With a rotor of infinite inertia the linear growth has no cap.

**Comparison with the records' switch (C-044 items 4 and 5; C-080 T3).** C-044's loop switches on when gamma lambda > 1, with T non-negative and the top pattern positive.

| records (C-044 / C-080) | turning-absorber cavity (candidate) |
|---|---|
| places outside the cone answer with gain gamma, which can exceed 1 | the outside reflector returns abs(rho_b) <= 1 (passive) |
| the surface returns a share, at most 1, as the records' reading of the energy sentence (C-079) requires | the turning surface returns abs(R_m) > 1 when omega < m Omega |
| onset gamma lambda = 1 | onset abs(R_m rho_b) = 1 and the phase fits |
| no phase condition (Perron) | complex round trip; the phase picks discrete frequencies |
| lit state steady, appears at a fold, capped by g bounded | growing state oscillates, winds m times, turns at omega_c/m < Omega; linear growth has no cap |
| gain at the places outside the cone, not accounted | the rotor's spin, accounted (Z2) |

The forms match only as "a gain times a return above one". The roles are swapped: in the records the gain is at the places outside the cone, in the turning model at the cone's surface.

## Z4. The cone as a stack of turning discs

**Picture.** Before: one turning cylinder. After: the cone as a pile of thin turning discs, wide at the rim and shrinking to nothing at the top point. Whether a wave is boosted does not depend on the height, only on whether it winds round more slowly than the cone turns. How much it is boosted does depend on height: near the top point the discs are too thin for the wave to reach and send back almost exactly what arrives.

**Approximation (stated).** Each height is an infinitely long cylinder of radius a(h) = 1 - h turning at the same Omega, with no coupling between heights. The 45 degree sides make the radius change at rate 1, so the approximation is never well justified, worst near A. The results are statements about the stack, not the cone.

- **Z4.1 (a corollary of Z1.3).** A mode is amplified at every height or at none. *Z4-b* now uses the direct complex solve at each height (1182 resolved heights agree; 18 near A at high m are below double-precision resolution), instead of the closed form's own sign.
- **Z4.2 (proved to leading order).** abs(R_m)^2 - 1 ~ -8 pi g x^(2m+1)/((m!)^2 4^m) for m >= 1, and ~ -2 pi g x for m = 0. *Z4-a* tests m = 0 at x = 1e-5 with tolerance 1e-3 (rel. error 3.1e-5), and checks that its correction is -pi x within 10% (observed 1.000). This catches a constant 0.5% off, which the first version's test at x = 1e-3 could not. This sits alongside W-099's sentence; it is not derived from it and gives it no meaning.
- **Z4.3 (proved to leading order).** For slow turning the largest gain is 8 pi beta (mV - x*) x*^(2m)/((m!)^2 4^m) at x* = 2 m^2 V/(2m+1), with V = Omega a (Z4-c). A strong effect needs a surface speed comparable to the wave speed, so over the cone the strong band is near the rim.

## Z5. Can rotation govern the reported threshold near 2.95?

**Picture.** Before: a hope that the turning cone's boost is what switches the records' cone on. After: the records' trunk, as written, has no way to tell one direction round the axis from another, no phase and no rotation, so turning cannot show up in it as it stands. Whether turning could act on amounts counted round the axis depends on what those amounts are. Averages of a wave round the axis do not see the turning. Totals of something never negative, such as wave energy round a ring, do see it.

**Restated result (both reviews; the orchestrating session's directive).**
1. *The trunk as encoded* (C-059's rings, C-080) has no resolution round the axis, no phase and no rotation, so rotation cannot appear in it as encoded. This is a fact about the encoding.
2. *Proved:* averaging a linear field round the axis keeps only its level part (m = 0), and on that part the rotation term drops out. The m = 0 equations, reflected share and cavity frequencies do not depend on Omega. Z5-a and Z5-NEG are labelled as identities: they can fail only if the code is broken. *Z5-OP* is new and can fail: it checks that the spectral angle derivative used in Z5-a gives, in d/dt + Omega d/dphi, the factor -i(omega - m Omega) that the model code writes by hand; it does not test the model code itself, whose factor Z1-L-a, Z1-L-b and Z1-TD-* protect. The reviewer's planted error (the angle derivative replaced by a second derivative) passed the first version and fails Z5-OP.
3. *Checked:* totals round a ring of non-negative or nonlinear quantities collect every winding and do respond to rotation. *Z5-RING*: in the cavity, the ring total of psi^2 at r = 3 for a winding-1 pattern decays with the body at rest and grows at 1.25 Omega_c; half the slope of its logarithm is -0.05592 and +0.02149 (Im omega = -0.05514 and +0.02154). The reviewer's own leapfrog gives +0.0215 above onset; its value at rest, -0.0202, does not match the top cavity root and is not used beyond its sign.
4. So "ruled out inside the trunk's encoding" holds only under one reading: the trunk's amounts as round-the-axis averages of a linear field. That reading is an agent's. It is not stated in the records, and nothing here shows that the records' choice "the surface counted all the way round the centre line" (W-098, in the session's words) excludes rotation. The records' amounts are non-negative, and their store law and answer law are nonlinear.

**Decision on Z5.2.** That rotational amplification governs the threshold near 2.95 is **not established**. It is not ruled out by the round-the-axis argument. The 2.95 figure was never rebuilt here.

**What the records would need for the question to have an answer.**
1. Resolution round the axis (windings m >= 1).
2. A field with phase that moves like a wave.
3. A rotation of the cone's interior relative to the outside, and an absorption law in the cone's own frame.
4. A law for the rotation if a cap or a lasting state is wanted.

Even then, the turning model's threshold is a rotation, not a gain of about 2.95, so a match would have to be argued, not read off. One observation tells the two mechanisms apart: stop the rotation. The rotational switch is then provably absent (Z3.2), while the records' switch is unaffected.

# What this does not establish

- That any model here is Will's, or that a cone turns at all. Will's statements of 2026-11-11 and 2026-11-14 are statements, not rulings; this work builds nothing on them.
- Anything general about what binds a field: V2 is one equation, two frequencies, finite times.
- The frequency at which the turning lump changes from breaking up to surviving (between 0.10 and 0.16, OPEN).
- That the cone's shape empties A: it does not; turning, a zero-value wall through A, or a field without the level part does, each as a hypothesis.
- Which surface condition, plane condition or closure belongs to the theory: none is fixed by W-090 to W-103.
- That the overlap with the Shadow band means anything: it does not carry one picture into the other.
- The exact 3D problem of a cone denser inside, and the true conical turning body (both use approximations the 45 degree sides do not satisfy).
- Anything relativistic; anything about surface speeds near or above the wave speed beyond the arithmetic of the slow-rotation model.
- A lasting or absent lit state for a turning model in general: one free-rotor run only.
- Whether rotation acts on the records' switch: not established either way.
- Nicholson's monotonicity (cited, checked on a grid) and Rellich's theorem (cited).
- Any empirical support.

# Hypotheses and tests for anything proposed

These tests apply to a physical wave system read as a cone. None names an observable that an application of the theory declares (premise review finding 22).

- **Candidate (V2): a self-bound field held by a conserved amount and saturating attraction.** Hypothesis: if a proposed interior dynamics has a conserved amount, a frequency below its free-wave band and attraction that saturates, it can form a self-bounded core without walls. Test that could fail: run the perturbation test of V2; the unwound state should survive where predicted, and the state should collapse when the saturation is removed. The Pohozaev balance is only a consistency check of the mathematics, not a falsifying test.
- **Candidate (V3e): winding as the reason A is empty.** Hypothesis: the field turns round the centre line. Test that could fail: winding predicts the field is also zero along the whole axis inside the cone. A system in which the axis inside carries field while A is empty contradicts this route. It would need a zero-value wall through A instead (the surface, which empties the whole surface, or the plane through A), or a field without the level part.
- **Candidate (H-Z1): a turning absorber.** Hypothesis: if a cone's interior turns relative to the outside and absorbs in its own frame, co-winding patterns slower than the turning come back stronger than they arrive. Test: compare returned to incoming for co-winding and counter-winding patterns; the ratio should exceed one only for the former, and be one exactly at omega = m Omega.
- **Candidate (H-Z3): a switch by rotation.** Hypothesis: a winding pattern grows once the turning passes a threshold that falls as the outside returns more. Test: vary the turning rate at a fixed outside. Onset should come at a definite rate, with winding number at least 1 and pattern speed below the turning rate. Stopping the rotation should remove it.
- Plain quantities outside any model: the asymmetry measure, the Pohozaev and Nehari residuals, the peak fraction, Omega_c, omega_c and the growth rates (for the stated parameters a = 1, b = 6, beta = 1, eta = 0.2).

# Review log

Sources of findings: arithmetic review of T3a (A-F1 to A-F9), arithmetic review of T3b (B-1 to B-8), premise review group B (P-1, P-4, P-8, P-16 to P-19, P-21, P-22 concern these pieces), and the orchestrating session's directives (D).

| finding | severity | action | check now covering it |
|---|---|---|---|
| A-F1 "what crosses the surface grows without bound, opposite of a vacuum" | major | fixed: nothing crosses a zero-value wall; the field vanishes at A; growth of the wall slope only in the full complement; tends to 0 in the records' outside part (0.867 and 4.915) | V4-WALL-EXP (new, from the 2D mode), V3-NU-SL |
| A-F2 outside region was the full complement, not the records' outside part | major | fixed: records' outside part computed with both plane conditions (12 exponents, three methods); old results labelled "full complement"; band count redone (9 of 18, 3 of 18) | V3-NU-SL, V3-FD-EXP-REC, V4-SPREAD |
| A-F3 "exactly when" list too narrow | major | fixed: lowest mode empty iff m not 0 or a zero-value wall through A; also for a field without the level part; proved by the Rayleigh quotient | V3-EMPTY-IFF, V3-EMPTY-NOWIND, V3-EMPTY-NOWIND-FD, V3-EMPTY-MODE |
| A-F4 the r^2 sentence | major | fixed: C^1 forces O(r) for abs(m) = 1, only o(r) for abs(m) >= 2; reviewer's "whatever abs(m)" not taken over (x + i y) | V3-NEG-C1-SHARP |
| A-F5 Derrick headline drops qualifications | minor | fixed in V1 and the plain words | (text) |
| A-F6 "a few time units" | minor | fixed: a few multiples of 1/beta | V2-NEG-CUBIC-SCALE (t beta = 2.00 at beta 0.5 and 0.25) |
| A-F7 "what binds" general | minor | fixed: scoped to the one equation | (text) |
| A-F8a cap table not tested independently (mutant 3) | minor | fixed: peaks recomputed from the field | V4-CAP-INDEP |
| A-F8b V5-m0 tolerance (mutant 4) | minor | fixed: error must fall, below 0.5% at V = 0.5 | V5-m0 |
| A-F8c nu = 0 check could not fail (mutant 7) | minor | fixed: second method for all 24 exponents | V3-NU-SL, V3-NU-N0, V3-EMPTY-IFF |
| A-F8d V4-NEG-OUT-D0 tested only a Bessel power | minor | fixed: exponent from the 2D mode; old check kept, relabelled | V4-WALL-EXP, V4-WALL-FORMULA |
| A-F8e band count resolution-sensitive | minor | fixed: third grid, parabolic refinement, edge cases listed | V4-FLAT-CONV |
| A-F9 closures not stated | minor | fixed: listed as choices | (text) |
| B-1 / P-1 Z5.1 "proved" unsound as worded | major | fixed: restated in four parts; ruled out only under an agent's reading; not established | Z5-RING (new), Z5-OP |
| B-2 Z5-a, Z5-NEG are identities (mutant 13) | minor | fixed: labelled identities; new operator check | Z5-OP |
| B-3 Z4-a m = 0 tolerance (mutant 12) | minor | fixed: x = 1e-5, tol 1e-3, correction checked | Z4-a |
| B-4 Z4-b tautological | minor | fixed: corollary of Z1.3; direct solve per height | Z4-b |
| B-5 / P-8 "no lasting lit state" from one run | minor / major | fixed: one free-rotor run, driven rotation not studied | Z3-g (relabelled) |
| B-6 weak mirrors need fast surfaces | minor | fixed: shown for eta <= 0.5; surface slower than the wave only for eta <= 0.1 (the reviewer's "eta <= 0.2" is not accepted: Omega_c a = 1.138 at eta = 0.2) | Z3-f (eta = 0.1 added) |
| B-7 Z3.1 equivalence condition | minor | fixed: condition stated | (text) |
| B-8 "+i" ill-posed | note | added | Z1-BC-NEG-UNB |
| P-4 universal "what binds" | major | fixed as A-F7 | (text) |
| P-16 W-099 read without saying so | minor | fixed: agent's reading stated; "matches a punctured cone" dropped; L1 unresolved | (text) |
| P-17 inside cases give the inside content; "filling" | minor | fixed: note at the top; "set up in" | (text) |
| P-18 C-079 attribution; "expressionspace" | minor | fixed in the Z3 table | (text) |
| P-19 energy sentence attributed to W-095 as if the row held it | minor | fixed: "Will's sentence of 2026-11-11, entered by W-095" | (text) |
| P-21 symbols in lead-ins | minor | fixed: plain-word opening | (text) |
| P-22 tests name no observable of the theory | minor | fixed: said beside the tests; Pohozaev marked as consistency check | (text) |
| D Part A region, zero-value sentence, what empties A, smoothness, what binds | directive | done as above | as above |
| D Part B trunk argument, rotor, "absorbs" beside W-095, strengthen checks | directive | done as above | as above |

No finding was rejected outright. Two corrections a reviewer proposed were not taken over as worded, each for the reason in its row: A-F4's "whatever abs(m)" and B-6's "eta <= 0.2". No negative result was deleted. No tolerance was loosened and no check was dropped. V4-NEG-OUT-D0 is kept, renamed V4-WALL-FORMULA and relabelled as formula consistency, and V4-WALL-EXP is added beside it.

**Planted errors reported as not caught, now caught.** Each was planted in a scratch copy under `/tmp/obelisk-foundations-onslaught-20261114/work/final/track3/` and the copy was run in full.

| planted error | scratch copy | now fails |
|---|---|---|
| T3a mutant 3: zero-value surface quantity J^2/x^3 -> J^2/x^2 | `mutA3_capexp.py` | V4-CAP-INDEP (diff 0.16); exit 1, 46/47 |
| T3a mutant 4: guide constant exp(1/4 - gamma) -> exp(0.30 - gamma) | `mutA4_guideconst.py` | V5-m0; exit 1, 46/47 |
| T3a mutant 7: m = 0 zero-slope exponent 0 -> 0.3 | `mutA7_nu0.py` | V3-NU-SL, V3-EMPTY-IFF, V3-FD-EXP, V4-NEG-N0; exit 1, 43/47 |
| T3b mutant 12: near-A m = 0 constant 2 pi -> 2.01 pi | `mutB12_nearA.py` | Z4-a; exit 1, 38/39 |
| T3b mutant 13: rotation operator d/dphi -> d^2/dphi^2 | `mutB13_dphi.py` | Z5-OP; exit 1, 38/39 |

T3a mutant 9 (the outside region cut to the records' part) is a change of region that the reviewer expected to change results. It needs no change: that region is now computed directly.

# Sources read

- `/tmp/obelisk-foundations-onslaught-20261114/work/t3a/T3A_RESULTS.md`, `t3a_verify.py`; `/tmp/obelisk-foundations-onslaught-20261114/work/t3b/T3B_RESULTS.md`, `t3b_verify.py` (the originals).
- `/tmp/obelisk-foundations-onslaught-20261114/session-22fdf85b/reviews/t3a_review.md`, `t3b_review.md`, and `premise_B_review.md` (findings 1, 3, 4, 8, 16 to 19, 21, 22, 23), all in full.
- The reviewers' scripts and outputs `checks/t3a_independent.py` and `.out`, `checks/t3b_independent.py` and `.out`, and the mutant diffs `checks/t3a_mutant_3, 4, 7, 9` and `checks/t3b_mutant_12, 13` (read only; not run).
- `/Users/will/Developer/obelisk/theory/CURRENT-POSITION.md`, lines 255 to 300 (the surface conjecture, W-095, W-097 to W-100, proved items 1 to 6 under W-103).
- `/Users/will/Developer/obelisk/theory/APPROVALS.jsonl`, rows W-095, W-097, W-098, W-099, W-100 and W-103 (the start of each row).
- Through the originals' own source lists: C-044, C-080, C-059 and the archive transcript turns 12 and 15 (not reread here).
- Known results named only for orientation, not read at the source: Rellich, Derrick, Pohozaev, Vakhitov-Kolokolov, the Bessel Wronskian, Nicholson's formula, Zel'dovich's rotational superradiance, Perron-Frobenius.

# Recheck log

After the review log above was written, a fresh reviewer rechecked only what had changed since the first reviews (report: `reviews/recheck_track3.md`). Its verdict: sound in substance, residual fixes needed. The orchestrating session applied the residual fixes below on 2026-11-14 and re-ran the script. These last edits were not themselves independently reviewed.

| # | severity | where | what the recheck found | what was done |
|---|---|---|---|---|
| 1 | major | 03_VORTEX_VACUUM_SUPERRADIANCE.md, In plain words, 'What holds' | The lead omits the qualifier review B-6 asked for: at the main case eta=0.2 the onset surface speed 1.138 exceeds the wave speed, outside the slow-turning reading; only eta=0.1 and 0.05 stay below. | applied as proposed |
| 2 | minor | Z3.4 text | Only four eta values were tried; the speed crossing between 0.1 and 0.2 was not located. | applied as proposed |
| 3 | minor | Table of claims, Z3.3 | Says checked at eta <= 0.5; only four values were checked. | applied as proposed |
| 4 | minor | Z5, restated result item 3 | The reviewer's at-rest -0.0202 disagrees with the top root -0.05514 (confirmed here) by a factor of 2.7, but is quoted as support; and half the log-slope is called the rate of the ring total of psi^2. | applied as proposed |
| 5 | minor | Z5, restated result item 2, and script check Z5-OP | Z5-OP tests the helper dphi_spectral, used only by Z5-a, not the model code, which writes the factor by hand. | applied as proposed |
| 6 | minor | V4 Picture | 'About a sixth' (0.158) comes from the full complement, while the records' regions start at 0.225; the full complement with a zero-value surface at m=0 also peaks at A. | applied as proposed |
| 7 | minor | V4, comparison with Shadow | 'Five of six' holds only with the records' closures; none of the six is in the band with the cap closure. | applied as proposed |
| 8 | minor | script check Z3-g (and the pasted output line) | The check label still says 'no lasting lit state', the old overstated wording. | applied: label changed and the output re-pasted |
| 9 | minor | script V4 (records' closures, band count) | The records'-closure peak table and the 9-of-18 count are checked only by grid convergence; a planted two-cell offset passes 47/47. | applied as a new check, V4-REC-INDEP, which pins the twelve peak positions to the recheck's independently computed values (largest difference 0.0020 of the slant; tolerance 0.003, first set at 0.005, see below); V4-SPREAD now also pins the counts 9 and 3. The planted error that had still passed (the wall slope taken two cells off the wall in the records' outside part) was planted again (`work/orchestrator/recheck_apply/track3A_mutant_walloffset.py`). With the new check at a tolerance of 0.005 it still passed (largest difference 0.0039); the tolerance was then set to 0.003, which the unchanged script meets (0.0020, the size the grid refinement predicts) and the planted error does not: it now fails V4-REC-INDEP, exit code 1. The tolerance was chosen knowing both numbers. |

Planted errors that still passed at the recheck, and what happened when they were planted again after the fixes:

- own: records' outside-part zero-value wall slope taken two cells off the wall

The planted error that had still passed (the wall slope taken two cells off the wall in the records' outside part) was planted again (`work/orchestrator/recheck_apply/track3A_mutant_walloffset.py`). With the new check at a tolerance of 0.005 it still passed (largest difference 0.0039); the tolerance was then set to 0.003, which the unchanged script meets (0.0020, the size the grid refinement predicts) and the planted error does not: it now fails V4-REC-INDEP, exit code 1. The tolerance was chosen knowing both numbers.

# Script output

`/Users/will/Developer/obelisk/package/.venv/bin/python -B /tmp/obelisk-foundations-onslaught-20261114/session-22fdf85b/track3_verify.py`, run from `/private/tmp` (working directory different from the script's folder). Exit code 0; total runtime 397.6 s (Part A 343.9 s, Part B 52.5 s, on a shared machine).

Re-run by the orchestrating session after the recheck fixes (2026-11-14), from `/tmp`: exit code 0. The output below is that run; any run line above it is the finaliser's earlier run.

```
============================== track3_partA_binding.py ==============================
[V1-DER-n2] Derrick scaling E(lam)=lam^(2-n)T+lam^(-n)U for the scaled test profile in 2 dimensions, by direct quadrature: PASS (max rel dev 2.04e-16 over lam in {0.5,0.8,1.3,2}, T=1.641482 U=0.907233, tol=1e-9)
[V1-DER-n3] Derrick scaling E(lam)=lam^(2-n)T+lam^(-n)U for the scaled test profile in 3 dimensions, by direct quadrature: PASS (max rel dev 1.32e-16 over lam in {0.5,0.8,1.3,2}, T=3.578730 U=1.334750, tol=1e-9)
[V1-DER-2ND] at a Derrick-stationary point in n>=3, E''(1)=2(2-n)T<0 (exact arithmetic, n=3..7): PASS (exact)
[V1-REL] 2D outgoing free wave: r|H_m(kr)|^2 tends to 2/(pi k) (so the integral of |u|^2 r dr grows linearly, not L2): PASS (max rel dev 6.93e-06 at r=400,800, m=0,1,2, tol=2e-3 (O(1/r) correction))
[V2-RES] cubic-quintic profiles (m=0,1,2; beta=0.05,0.10,0.15,0.17) satisfy the radial ODE by an independent centred-difference residual, second order: PASS (max rel residual 6.04e-06 (h=0.02), 1.59e-06 (h=0.01), ratio 3.80; tol 2e-5 and ratio in (3,5))
[V2-CORE] core law: d ln R/d ln r equals |m| + 2 c2 r^2 + O(r^4) (Frobenius, c2 from the series); the remainder shrinks like r^4: PASS (max |dev| 2.47e-08 at r=0.05, 1.54e-09 at r=0.025 (ratio 16.0, r^4 predicts 16); tol: <1e-4 and ratio >8)
[V2-TAIL] tail: R(r)/K_m(sqrt(beta) r) is constant beyond the core (relative spread): PASS (max rel spread 8.94e-07, tol 1e-4 (nonlinear correction ~R^2<1e-6 relative, plus integrator))
[V2-POH] Pohozaev (Derrick) identity int(beta R^2 - R^4/2 + R^6/3) = 0 holds for every state: the conserved-norm term beta*N is what lets the state exist: PASS (max |P|/(beta N) 2.92e-07, tol 1e-6)
[V2-NEH] Nehari identity int(R'^2 + m^2R^2/r^2 + beta R^2 - R^4 + R^6) = 0 for every state: PASS (max rel 6.11e-07, tol 1e-6)
    N(beta) table: m=0 b=0.05 N=15.0623; m=0 b=0.10 N=23.7404; m=0 b=0.15 N=86.0010; m=0 b=0.17 N=368.0085; m=1 b=0.05 N=58.7156; m=1 b=0.10 N=80.5096; m=1 b=0.15 N=179.1343; m=1 b=0.17 N=560.7284; m=2 b=0.05 N=108.7948; m=2 b=0.10 N=148.2576; m=2 b=0.15 N=321.6954; m=2 b=0.17 N=942.9337
[V2-NSLOPE] dN/dbeta > 0 for m=0,1,2 at beta=0.05,0.10,0.15 (Vakhitov-Kolokolov sign; not sufficient for stability against splitting): PASS (m=0 b=0.05 N=15.0623 dN/db=96.14; m=0 b=0.10 N=23.7404 dN/db=315.55; m=0 b=0.15 N=86.0010 dN/db=4182.16; m=1 b=0.05 N=58.7156 dN/db=278.72; m=1 b=0.10 N=80.5096 dN/db=694.19; m=1 b=0.15 N=179.1343 dN/db=5823.64; m=2 b=0.05 N=108.7948 dN/db=507.90; m=2 b=0.10 N=148.2576 dN/db=1249.25; m=2 b=0.15 N=321.6954 dN/db=10031.20)
    cubic m=0: N(beta=1)=11.70088 N(beta=0.25)=11.70089
    cubic m=1: N(beta=1)=48.29835 N(beta=0.25)=48.29835
[V2-CUBIC-SCALE] pure cubic: N does not depend on beta and R_b(r)=sqrt(b)R_1(sqrt(b)r) (critical case; the family is marginal): PASS (rel dN 9.80e-07, profile dev 3.30e-12, tol 1e-6)
[V2-EVO-CONV] split-step energy error falls like dt^2 (m=1, beta=0.05, t<=20): PASS (max |dH/H| 6.09e-07 (dt=0.04), 9.61e-08 (dt=0.02), 2.40e-08 (dt=0.01); ratio of the finer pair 4.00, expected 4 (coarsest pair 6.34, pre-asymptotic))
[V2-EVO-STAT] unperturbed m=1, beta=0.16 state keeps |psi| fixed for t<=50: PASS (max change of |psi| / max|psi| = 1.67e-04, tol 5e-3)
    CQ m=1 beta=0.05 seed 1: asymmetry at end 0.768, max 0.768, final t=150; peak |psi| ratio 1.791; |dN| 1.2e-12 |dH| 3.8e-05
    CQ m=1 beta=0.05 seed 2: asymmetry at end 0.769, max 0.769, final t=150; peak |psi| ratio 1.785; |dN| 1.2e-12 |dH| 3.8e-05
    CQ m=1 beta=0.16 seed 1: asymmetry at end 0.011, max 0.014, final t=250; peak |psi| ratio 0.986; |dN| 2.0e-12 |dH| 3.5e-06
    CQ m=1 beta=0.16 seed 2: asymmetry at end 0.009, max 0.015, final t=250; peak |psi| ratio 0.987; |dN| 2.0e-12 |dH| 4.9e-06
    CQ m=0 beta=0.05 seed 1: asymmetry at end 0.016, max 0.016, final t=250; peak |psi| ratio 0.974; |dN| 2.1e-12 |dH| 5.2e-05
[V2-EVO-NORM] norm conserved in every cubic-quintic run: PASS (max |dN/N| 2.1e-12, tol 1e-10)
[V2-EVO-ENERGY] energy conserved in every cubic-quintic run: PASS (max |dH/H| 5.2e-05, tol 1e-4 (dt=0.04, O(dt^2)))
[V2-EVO-m1-LOW] m=1 at beta=0.05 breaks up (asymmetry of the density grows past 0.5), same outcome for two noise seeds: PASS (final asymmetries [np.float64(0.768), np.float64(0.769)] (start ~0.02))
[V2-EVO-m1-HIGH] m=1 at beta=0.16 survives (asymmetry stays below 0.05 to t=250), two seeds: PASS (max asymmetries [np.float64(0.014), np.float64(0.015)])
[V2-EVO-m0-LOW] m=0 at beta=0.05 (no winding) survives the same perturbation to t=250: PASS (max asymmetry [np.float64(0.016)])
[V2-NEG-WIND] the claim 'winding stabilises a self-bound core' is false; counterexample: at beta=0.05 the wound (m=1) state breaks up while the unwound (m=0) state with the same nonlinearity and perturbation survives: CONFIRMED (m=1 final asym 0.768 vs m=0 max asym 0.016)
[V2-NEG-CUBIC] winding alone (pure cubic, no saturation) does not hold a core together: the perturbed m=1 state collapses (peak grows past 4x before t=20): CONFIRMED (peak ratio 5.27 at t=4.00, asym 0.41)
[V2-NEG-CUBIC-SCALE] pure cubic m=1 also collapses at beta=0.25, and the collapse time times beta agrees with the beta=0.5 run within a factor 2 (time scale 1/beta, not a fixed few units): CONFIRMED (beta=0.5: peak x5.27 at t=4.00 (t*beta=2.00); beta=0.25: peak x4.37 at t=8.00 (t*beta=2.00))
[V2-NEG-TOWNES] pure cubic m=0 is knife-edge: 2% more amplitude collapses, 2% less spreads away: CONFIRMED (x1.02: peak ratio 5.00 at t=7.00; x0.98: peak ratio 0.180 at t=30)
[V3-NEG-C1] the claim 'C^1 with winding m vanishes like r^|m|' is false as stated; counterexample (x+iy)^3/r: gradient -> 0 linearly (C^1), winding 3, |psi|/r^3 = 1/r unbounded: CONFIRMED (max|grad| 3.606e-02 at r=1e-2, 3.606e-03 at r=1e-3 (ratio 10.000); |psi|/r^3 at r=1e-3 = 1000; winding 3.000000)
[V3-NEG-C1-SHARP] C^1 with winding 3 does not force even r^2: r^1.1 e^(3i phi) is C^1 (gradient -> 0 like r^0.1, matching the exact size), |psi|/r^2 unbounded; C^1 forces only o(r) for |m| >= 2: CONFIRMED (max|grad| 2.0161, 1.6014, 1.2721 at r=1e-2,1e-3,1e-4 (exact 2.0161, 1.6014, 1.2721); |psi|/r^2 at r=1e-4 = 3981; winding 3.000000)
[V3-TOPO-LEMMA] a polynomial of degree < m has zero e^(i m phi) coefficient on a circle (step in the proof that C^|m| fields with winding m are O(r^|m|)); degree m does not: PASS (max rel coeff, degree<m: 7.8e-17; min coeff with (x+iy)^m added: 0.240)
    nu table, first version's regions (in = inside the cone; out = FULL COMPLEMENT, theta > 45 deg from the downward axis, including above A): in D m=0: 2.547899; in D m=1: 4.405329; in D m=2: 6.138763; in N m=0: nu=0 (P=1); in N m=1: 2.000000; in N m=2: 3.633239; out D m=0: 0.463099; out D m=1: 1.245077; out D m=2: 2.136567; out N m=0: nu=0 (P=1); out N m=1: 0.857168; out N m=2: 1.874254
[V3-NU-AGREE] lowest exponent nu by angular ODE shooting equals the root of scipy's Legendre function P_nu^m (inside; full complement): PASS (max |diff| 1.0e-10, tol 1e-8)
    nu table, records' outside part 0<=D<=r (theta 45..90 deg), condition on the surface x condition on the plane through A: m=0 DD: 3.462023; m=0 DN: 1.430475; m=0 ND: 1.695330; m=0 NN: 0.000000; m=1 DD: 3.611785; m=1 DN: 1.695330; m=1 ND: 2.000000; m=1 NN: 0.721788; m=2 DD: 4.030841; m=2 DN: 2.344749; m=2 ND: 2.743149; m=2 NN: 1.775613
[V3-NU-SL] every tabulated lowest exponent (inside 6, full complement 6, records' outside part 12, including the three nu=0 cases) equals the lowest eigenvalue of a finite-difference Sturm-Liouville solve of the angular problem: PASS (max |table - SL(n=4000)| 1.2e-07, |SL(2000) - SL(4000)| 3.7e-07, tol 1e-5)
[V3-NU-N0] m=0 with zero slope on every boundary through A (inside; full complement; records' outside part with a zero-slope plane): the lowest angular eigenvalue is 0 and its eigenfunction is constant (a level field): PASS (lowest eigenvalues ['-6.4e-09', '-1.8e-10', '-6.9e-09'], eigenvector spread 3.4e-11)
[V3-EMPTY-IFF] lowest mode: nu = 0 (field level, not empty, at A) exactly when m = 0 and every boundary through A has zero slope; nu > 0 (A empty) in every other case of all 24 (records' regions and full complement): PASS (smallest nonzero lowest exponent 0.4631)
[V3-EMPTY-NOWIND] the first version's list 'A is empty only with winding or a zero-value cone surface' is too narrow: records' outside part, m=0, zero-slope surface, zero-value plane through A gives nu > 0: CONFIRMED (nu = 1.695330 (shooting), 1.695330 (SL))
[V3-NU-EXACT] nu = 2 exactly with angular function sin(theta)cos(theta): inside, zero slope, m=1; and records' outside part, m=1, zero-slope surface, zero-value plane: PASS (nu=2.000000000000, 2.000000000000)
[V3-NU-ID] derivative identity (dP/dtheta of an m=0 solution solves the m=1 equation): second m=0 zero-slope exponent = m=1 zero-value exponent (inside, full complement, records' outside part with zero-slope plane -> m=1 zero value on both); m=0 surf N plane D = m=1 surf D plane N: PASS (4.40532918 vs 4.40532918; 1.24507709 vs 1.24507709; 3.61178463 vs 3.61178463; 1.69533019 vs 1.69533019)
[V3-EMPTY-MODE] a field chosen without the level angular part also empties A: the second m=0 zero-slope angular mode has nu > 0 (inside, full complement, records' outside part): CONFIRMED (nu = 4.405329, 1.245077, 3.611785)
    FD n=160 in D m=0: k^2=36.9196 nu_fit=2.5706 nu=2.5479 u(A)=0.000
    FD n=160 in D m=1: k^2=62.2823 nu_fit=4.4325 nu=4.4053 u(A)=0.000
    FD n=160 in D m=2: k^2=90.0632 nu_fit=6.1746 nu=6.1388 u(A)=0.000
    FD n=160 in N m=0: k^2=7.6872 nu_fit=0.0170 nu=0.0000 u(A)=1.000
    FD n=160 in N m=1: k^2=23.7361 nu_fit=2.0178 nu=2.0000 u(A)=0.000
    FD n=160 in N m=2: k^2=40.8431 nu_fit=3.6519 nu=3.6332 u(A)=0.000
    FD n=160 fullcomp D m=0: k^2=11.7701 nu_fit=0.4638 nu=0.4631 u(A)=0.000
    FD n=160 fullcomp D m=1: k^2=19.5875 nu_fit=1.2430 nu=1.2451 u(A)=0.000
    FD n=160 fullcomp D m=2: k^2=30.7645 nu_fit=2.1355 nu=2.1366 u(A)=0.000
    FD n=160 fullcomp N m=0: k^2=8.3524 nu_fit=0.0004 nu=0.0000 u(A)=1.000
    FD n=160 fullcomp N m=1: k^2=15.8614 nu_fit=0.8601 nu=0.8572 u(A)=0.000
    FD n=160 fullcomp N m=2: k^2=27.0330 nu_fit=1.8760 nu=1.8743 u(A)=0.000
    FD n=160 rec-out m=0 surf D plane D: k^2=48.7541 nu_fit=3.4616 nu=3.4620 u(A)=0.000
    FD n=160 rec-out m=0 surf D plane N: k^2=23.8318 nu_fit=1.4317 nu=1.4305 u(A)=0.000
    FD n=160 rec-out m=0 surf N plane D: k^2=21.9148 nu_fit=1.6923 nu=1.6953 u(A)=0.000
    FD n=160 rec-out m=0 surf N plane N: k^2=8.5077 nu_fit=0.0007 nu=0.0000 u(A)=1.000
    FD n=160 rec-out m=1 surf D plane D: k^2=51.0940 nu_fit=3.6126 nu=3.6118 u(A)=0.000
    FD n=160 rec-out m=1 surf D plane N: k^2=27.0990 nu_fit=1.6978 nu=1.6953 u(A)=0.000
    FD n=160 rec-out m=1 surf N plane D: k^2=25.1115 nu_fit=2.0009 nu=2.0000 u(A)=0.000
    FD n=160 rec-out m=1 surf N plane N: k^2=14.6362 nu_fit=0.7269 nu=0.7218 u(A)=0.000
    FD n=160 rec-out m=2 surf D plane D: k^2=57.8991 nu_fit=4.0336 nu=4.0308 u(A)=0.000
    FD n=160 rec-out m=2 surf D plane N: k^2=35.8366 nu_fit=2.3484 nu=2.3447 u(A)=0.000
    FD n=160 rec-out m=2 surf N plane D: k^2=33.6755 nu_fit=2.7476 nu=2.7431 u(A)=0.000
    FD n=160 rec-out m=2 surf N plane N: k^2=25.7940 nu_fit=1.7800 nu=1.7756 u(A)=0.000
[V3-FD-EXP] 2D finite-difference modes in the (r,D) half-plane (inside with flat base; full complement with box) show density ~ R^(2 nu) near A with the tabulated nu: PASS (max |nu_fit - nu| 0.0602 (h=1/80), 0.0359 (h=1/160); tol 0.04 and decreasing)
[V3-FD-EXP-REC] 2D finite-difference modes in the records' outside part 0<=D<=r<=1 (wall r=1, plane condition as stated) show density ~ R^(2 nu) near A with the tabulated nu: PASS (max |nu_fit - nu| 0.0089 (h=1/80), 0.0051 (h=1/160); tol 0.04 and decreasing)
[V3-NEG-GEOM] the claim 'the cone geometry forces the field to vanish at A' is false; counterexample: m=0, zero slope on every boundary through A, lowest mode (inside; full complement; records' outside part): CONFIRMED (u(A)/max|u| = 1.0000 (inside), 0.9998 (full complement), 1.0000 (records' outside part) at h=1/160)
[V3-EMPTY-NOWIND-FD] records' outside part, m=0, zero-slope surface, zero-value plane: the computed lowest mode is zero at A (A empty with no winding and no zero-value surface): CONFIRMED (A lies on the zero-value plane, u(A)=0.0; fitted nu 1.6923 vs 1.6953)
    cap closure (spherical cap at slant sqrt2 with zero value; an alternative closure, not the records' region): fraction of the way from A to the rim at which the surface quantity peaks: in D m=0: 0.508; in D m=1: 0.644; in D m=2: 0.708; in N m=0: 0.000; in N m=1: 0.580; in N m=2: 0.676; fullcomp D m=0: 0.000; fullcomp D m=1: 0.237; fullcomp D m=2: 0.455; fullcomp N m=0: 0.000; fullcomp N m=1: 0.438; fullcomp N m=2: 0.569; rec-out m=0 surf D plane D: 0.589; rec-out m=0 surf D plane N: 0.306; rec-out m=0 surf N plane D: 0.552; rec-out m=0 surf N plane N: 0.000; rec-out m=1 surf D plane D: 0.599; rec-out m=1 surf D plane N: 0.376; rec-out m=1 surf N plane D: 0.580; rec-out m=1 surf N plane N: 0.410; rec-out m=2 surf D plane D: 0.624; rec-out m=2 surf D plane N: 0.484; rec-out m=2 surf N plane D: 0.632; rec-out m=2 surf N plane N: 0.560
[V4-CAP-ROOT] cap-closure peak positions by dense sampling agree with the root of the derivative (36 cases): PASS (max diff 1.2e-06 of the slant, tol 1e-5)
[V4-CAP-INDEP] cap-closure peak positions agree with an independent computation from the field u(R,theta) itself (36 cases): PASS (max |diff| 2.4e-06 of the slant, tol 1e-4)
    finite-difference closures (h=1/240; flat base inside, r=1 wall for the records' outside part, box for the full complement): in D m=0: 0.386; in D m=1: 0.512; in D m=2: 0.579; in N m=0: 0.000; in N m=1: 0.494; in N m=2: 0.591; fullcomp D m=0: 0.000; fullcomp D m=1: 0.158; fullcomp D m=2: 0.325; fullcomp N m=0: 0.000; fullcomp N m=1: 0.351; fullcomp N m=2: 0.475; rec-out m=0 surf D plane D: 0.460; rec-out m=0 surf D plane N: 0.225; rec-out m=0 surf N plane D: 0.460; rec-out m=0 surf N plane N: 0.000; rec-out m=1 surf D plane D: 0.468; rec-out m=1 surf D plane N: 0.277; rec-out m=1 surf N plane D: 0.486; rec-out m=1 surf N plane N: 0.325; rec-out m=2 surf D plane D: 0.491; rec-out m=2 surf D plane N: 0.362; rec-out m=2 surf N plane D: 0.536; rec-out m=2 surf N plane N: 0.463
[V4-FLAT-CONV] finite-difference peak positions (parabolic refinement) converge: change h=1/80->1/160 and 1/160->1/240: PASS (max change 0.0036 then 0.0012, tol 0.01 and not growing)
[V4-REC-INDEP] records' outside part, records' closures: the 12 finite-difference peak positions agree with an independent computation by particular solutions (reference values from the recheck): PASS (max |diff| 0.0020 of the slant, tol 0.003 (the grid refinement above changes these positions by about 0.001 to 0.002 at this spacing))
[V4-NEG-N0] with m=0 and zero slope on every boundary through A the surface quantity peaks AT A, not mid-cone (cap and finite-difference closures; inside, full complement, records' outside part): CONFIRMED (cap ['0.0e+00', '0.0e+00', '0.0e+00']; FD ['0.000', '0.000', '0.000'])
[V4-WALL-FORMULA] [formula consistency, not physics] small-argument power of J_(nu+1/2)^2/x^3 is 2nu-2 (full complement, zero value, m=0): PASS (nu=0.4631, log-slope -1.0738 vs 2nu-2=-1.0738)
[V4-WALL-EXP] zero-value surface, m=0: the wall slope squared computed from the 2D finite-difference mode grows toward A like R^(2nu-2) in the full complement (nu<1) but tends to 0 in the records' outside part (nu>1), while the field itself vanishes at A in all three: PASS (fullcomp D m=0: fitted -1.072 vs 2nu-2 = -1.074; rec-out m=0 surf D plane N: fitted 0.867 vs 2nu-2 = 0.861; rec-out m=0 surf D plane D: fitted 4.915 vs 2nu-2 = 4.924; h=1/240, tol 0.05)
    in the reported Shadow band [1/3, 1/2], records' regions (inside 6 + records' outside part 12): records' closures (flat base, wall r=1): 9 of 18 ['in D m=0', 'in N m=1', 'rec-out m=0 surf D plane D', 'rec-out m=0 surf N plane D', 'rec-out m=1 surf D plane D', 'rec-out m=1 surf N plane D', 'rec-out m=2 surf D plane D', 'rec-out m=2 surf D plane N', 'rec-out m=2 surf N plane N']; cap closure: 3 of 18 ['rec-out m=1 surf D plane N', 'rec-out m=1 surf N plane N', 'rec-out m=2 surf D plane N']
    first version's regions (inside + full complement, 12 each closure, labelled 'full complement, not the records' outside part'): box/flat 4 of 12, cap 2 of 12; total 6 of 24
    resolution-sensitive cases (membership changes between h=1/160 and 1/240, or within 0.01 of a band edge): [('in N m=1', np.float64(0.4939)), ('rec-out m=1 surf N plane N', np.float64(0.3253)), ('rec-out m=2 surf D plane D', np.float64(0.4908)), ('fullcomp D m=2', np.float64(0.3249))]
[V4-SPREAD] on the records' regions the peak position depends on case, plane condition and closure: across the 36 cases it ranges over more than 0.5 of the slant: PASS (range 0.000 to 0.708; 12 of 36 in [1/3,1/2] (9 records' closures, 3 cap))
    V5 m=0 V=3: beta^2 from matching [6.863238], from radial FD [np.float64(6.86329)]
    V5 m=0 V=6: beta^2 from matching [32.777251, 15.509643], from radial FD [np.float64(32.777416), np.float64(15.510843)]
    V5 m=1 V=3: beta^2 from matching [2.606653], from radial FD [np.float64(2.606724)]
    V5 m=1 V=6: beta^2 from matching [26.377026, 3.957708], from radial FD [np.float64(26.377413), np.float64(3.958943)]
    V5 m=2 V=3: beta^2 from matching [], from radial FD []
    V5 m=2 V=6: beta^2 from matching [18.144444], from radial FD [np.float64(18.14506)]
[V5-CHAR-FD] guided-mode condition p J_m'(p)/J_m(p) = q K_m'(q)/K_m(q) agrees with a direct radial eigenvalue computation (m=0,1,2; V=3,6), second-order FD: PASS (max rel diff in beta^2: 1.25e-03 (N=3000), 3.12e-04 (N=6000), ratio 4.00 (expect 4); after Richardson extrapolation 8.48e-08, tol 2e-5)
[V5-CUTOFF] cutoff V_c(m) is the first zero of J_(m-1): m=1 -> 2.4048, m=2 -> 3.8317: PASS (found 2.4048, 3.8317; tol 2e-3 (root-scan resolution near q->0))
[V5-m0] m=0 is guided at every V>0 (no cutoff) but its decay rate q ~ 2exp(1/4-gamma)exp(-2/V^2) -> 0 (relative error falling, below 0.5% at V=0.5) and its share in the core -> 0: it spreads without bound toward A: PASS (V=1.0 q=2.024e-01 pred=1.951e-01 rel err 3.70e-02 core fraction 1.72e-01; V=0.7 q=2.448e-02 pred=2.434e-02 rel err 5.97e-03 core fraction 1.00e-02; V=0.5 q=4.850e-04 pred=4.837e-04 rel err 2.65e-03 core fraction 1.51e-05)
runtime 137.7 s
SUMMARY Track 3 Part A: 48/48 checks passed
runner: track3_partA_binding.py exit code 0
============================== track3_partB_rotation.py ==============================
[Z1-BC-a] closed-form |R_m|^2 (Wronskian) equals |R_m|^2 from the direct complex solve, 4000 random (m<=5, omega, Omega, beta, a): PASS (max rel diff 4.76e-13, tol=1e-9)
[Z1-BC-b] sign(|R_m|^2 - 1) from the direct solve = sign(m Omega - omega) for omega > 0, same points where | |R|^2 - 1 | > 1e-10: PASS (3942/3942 agree; 58 points with | |R|^2-1 | < 1e-10 left out (small omega a, high m))
[Z1-BC-b2] cancellation-free form |R|^2-1 = -(8g/(pi x))/|H1'+i g H1|^2 matches the direct solve (where |R|^2-1 > 1e-6) and its sign is sign(m Omega - omega) at all 3000 points: PASS (max rel diff 5.2e-10, tol=1e-8)
[Z1-BC-c] energy-flux identity 1-|R|^2 = (pi a beta/2)(omega - m Omega)|psi(a)|^2 (lab-frame power into the body), points with |1-|R|^2| > 1e-6: PASS (max rel diff 4.81e-10, tol=1e-8)
[Z1-BC-d] at omega = m Omega exactly, |R_m|^2 = 1 (m=1,2,3, Omega=1.3, beta=1): PASS (|R|^2-1 = ['-2.2e-16', '0.0e+00', '-2.2e-16'], tol=1e-12)
[Z1-BC-e] m = 0: |R_0|^2 < 1 for every omega > 0 and every Omega (Omega drops out): PASS (max |R_0|^2 = 0.5594 over 120 points)
[Z1-BC-f] |H^(1)_m(x)|^2 strictly decreasing on (0.02,30), m=0..6 (Nicholson; so H1' + i g H1 != 0 and |R_m| is finite at every real omega > 0): PASS (20000-point grid each m)
[Z1-BC-NEG] the boundary condition U'(a) = +i beta (omega - m Omega) U(a) is absorbing under exp(i(m phi - omega t)) is false: at Omega = 0 it gives |R|^2 > 1 (it emits); the absorbing sign is -i: CONFIRMED (min |R|^2 at Omega=0 with +i = 1.0116 over m=0,1,2, omega=0.5,1.5,3)
[Z1-BC-NEG-UNB] with beta=1 and '+i', the reflected share at rest grows without bound with frequency (about 16 x^2): ill-posed, not merely emitting: CONFIRMED (|R_1|^2 at x = 1, 10, 100, 1000: 7.49, 1.56e+03, 1.6e+05, 1.6e+07)
[Z1-L-a] damped layer, frequency domain: 1-|R|^2 = (pi/2)(omega - m Omega) * integral sigma |U|^2 r dr (ODE shooting, 25 cases): PASS (max rel diff 1.02e-08, tol=1e-4 (trapezoid on 4001 pts))
[Z1-L-b] damped layer: sign(|R|^2-1) = sign(m Omega - omega) for m=0,1,2 on both sides of threshold: PASS (m0 Om3.0 w3.0:0.553; m1 Om1.5 w3.0:0.762; m1 Om6.0 w3.0:1.721; m2 Om0.75 w3.0:0.835; m2 Om3.0 w3.0:1.428)
[Z1-TD-a] time-domain damped layer, m=2 Omega=3 (amplifying): per-frequency |out/in|^2 at r=25 matches |R(omega)|^2 from ODE shooting, omega in [2.75,3.25]: PASS (max rel err 6.07e-05 at h=0.02, tol=1e-2; |out/in|^2=1.4285 vs |R|^2=1.4285 at omega=3)
[Z1-TD-b] convergence of Z1-TD-a under refinement h=0.04 -> 0.02 (second-order scheme: error should fall by about 4): PASS (err h=0.04 2.67e-04, h=0.02 6.07e-05, ratio 4.41, need > 2.5)
[Z1-TD-m0-Om3.0] wave packet energy out/in, m=0, Omega=3.0, omega0=3: absorbing (m Omega < omega0); equals the spectrally weighted |R|^2; per-frequency ratio matches: PASS (E_out/E_in=0.5509, weighted |R|^2=0.5511, probe-flux ratio=0.5509, per-freq err 4.3e-04, tol=1e-2)
[Z1-TD-m1-Om1.5] wave packet energy out/in, m=1, Omega=1.5, omega0=3: absorbing (m Omega < omega0); equals the spectrally weighted |R|^2; per-frequency ratio matches: PASS (E_out/E_in=0.7586, weighted |R|^2=0.7587, probe-flux ratio=0.7586, per-freq err 1.8e-04, tol=1e-2)
[Z1-TD-m1-Om6.0] wave packet energy out/in, m=1, Omega=6.0, omega0=3: amplifying (m Omega > omega0); equals the spectrally weighted |R|^2; per-frequency ratio matches: PASS (E_out/E_in=1.7147, weighted |R|^2=1.7143, probe-flux ratio=1.7147, per-freq err 2.7e-04, tol=1e-2)
[Z1-TD-m2-Om0.75] wave packet energy out/in, m=2, Omega=0.75, omega0=3: absorbing (m Omega < omega0); equals the spectrally weighted |R|^2; per-frequency ratio matches: PASS (E_out/E_in=0.8313, weighted |R|^2=0.8313, probe-flux ratio=0.8313, per-freq err 4.2e-05, tol=1e-2)
[Z1-TD-m2-Om3.0] wave packet energy out/in, m=2, Omega=3.0, omega0=3: amplifying (m Omega > omega0); equals the spectrally weighted |R|^2; per-frequency ratio matches: PASS (E_out/E_in=1.4270, weighted |R|^2=1.4269, probe-flux ratio=1.4270, per-freq err 6.1e-05, tol=1e-2)
[Z2-TD-a] budget dE = Omega dL - (heat in the body's frame) over the whole run, 5 runs, h=0.02: PASS (max |residual|/E_in = 3.25e-04, tol=2e-3)
[Z2-TD-b] budget residual converges under refinement (m=2, Omega=3): PASS (h=0.04 -7.80e-04, h=0.02 -1.96e-04)
[Z2-TD-c] angular momentum / energy of the incoming packet = m * <1/omega> (energy-weighted), about m/omega0; zero for m = 0: PASS (m0: L/E=0.0000 pred 0.0000; m1: L/E=0.3325 pred 0.3324; m1: L/E=0.3325 pred 0.3324; m2: L/E=0.6650 pred 0.6647; m2: L/E=0.6650 pred 0.6647, tol=1e-2)
[Z2-TD-d] in amplifying runs the body still heats in its own frame (integral Q > 0) while the lab-frame power into the body is negative (the wave gains); in absorbing runs the lab-frame power is positive: PASS (m0 Om3.0: heat 0.449, lab 0.449; m1 Om1.5: heat 0.122, lab 0.241; m1 Om6.0: heat 0.713, lab -0.715; m2 Om0.75: heat 0.085, lab 0.169; m2 Om3.0: heat 0.422, lab -0.427 (in units of E_in))
[Z1-TD-c] time windows separate: probe signal at the split time is small relative to its peak: PASS (max edge/peak 1.3e-07)
(elapsed 26 s)
[Z3-a] Omega = 0 (body at rest), m=0,1,2, eta=0.2: every cavity frequency found has Im omega < 0: PASS (largest Im omega = -0.0551)
[Z3-b] m = 0: the cavity frequencies do not depend on Omega (top root at Omega=0 and Omega=5): PASS (0.734468-0.175705j vs 0.734468-0.175705j)
[Z3-c-m1] onset for m=1, eta=0.2: at the critical rotation the growing cavity frequency is real, lies below m Omega_c, and there |R_m| |rho_b| = 1 with the phase of R_m rho_b a multiple of 2 pi: PASS (Omega_c=1.138059, omega_c=0.838200, m Omega_c=1.1381, |R|=1.5020, |rho|=0.6658, |R rho|-1=5.8e-13, phase=4.2e-14)
[Z3-c-m2] onset for m=2, eta=0.2: at the critical rotation the growing cavity frequency is real, lies below m Omega_c, and there |R_m| |rho_b| = 1 with the phase of R_m rho_b a multiple of 2 pi: PASS (Omega_c=1.063860, omega_c=1.614401, m Omega_c=2.1277, |R|=1.5107, |rho|=0.6619, |R rho|-1=-6.1e-13, phase=-6.5e-15)
[Z3-d] time-domain cavity (m=1, Omega=1.25 Omega_c): growth rate equals Im omega of the top root of the characteristic equation: PASS (Im omega=0.02154, td h=0.04 0.02149, h=0.02 0.02153, rel err 2.5e-04, tol=2e-2)
[Z3-d-conv] growth-rate error falls under refinement h=0.04 -> 0.02: PASS (rel err 1.92e-03 -> 2.54e-04)
[Z3-e] time domain, m=1: decays at 0.95 Omega_c and grows at 1.05 Omega_c (onset seen without the characteristic equation): PASS (rates -0.00548 (root -0.00542), 0.00502 (root 0.00506))
[Z3-f] m=1: the onset rotation falls as the reflector returns more (eta = 0.5, 0.2, 0.1, 0.05); onset surface speed Omega_c a compared with the wave speed 1 (the slow-rotation reading of 'its own frame' needs it well below 1): PASS (Omega_c a = 2.2531, 1.1381, 0.9763, 0.6945 (a = 1): above the wave speed for eta >= 0.2, below it for eta <= 0.1)
[Z3-g] ONE run, a free rotor of finite inertia with nothing driving its spin (I=50, m=1, start 1.3 Omega_c, small seed; a driven rotation was not studied): the wave grows, the rotor spins down, the wave energy peaks when the rotation passes Omega_c, then decays; the rotation ends between omega_c and Omega_c; no lasting lit state in this one run: PASS (Omega: 1.4795 -> 0.9468 (omega_c=0.8382, Omega_c=1.1381); Omega at the energy peak / Omega_c - 1 = 3.7e-03 (tol 2e-2); E: start 5.93e-04, peak 3.95e+00 at t=342, end 4.05e-09; largest rise of Omega in a record step 1.8e-07)
(elapsed 35 s)
[Z4-a] near A (disc radius -> 0): |R_m|^2 - 1 -> -2 pi g x (m=0), -8 pi g x^(2m+1)/((m!)^2 4^m) (m>=1), x = omega a, g = beta(1 - m Omega/omega): PASS (m0: rel err 3.2e-03 (x=1e-3), 3.1e-05 (x=1e-5), correction/(-pi x) = 1.000; m1: rel err 2.8e-05 (x=1e-2), 2.5e-06 (x=1e-3); m2: rel err 6.2e-04 (x=1e-2), 6.2e-06 (x=1e-3); m3: rel err 7.2e-04 (x=1e-2), 7.2e-06 (x=1e-3), tol: m>=1 1e-2 and falling; m=0 1e-3 at x=1e-5 and correction -pi x within 10%)
[Z4-b] stack of discs (corollary of Z1.3), Omega the same at every height: by the direct solve, a mode (m, omega) is amplified at every height or at none (sign fixed by m Omega - omega), 300 heights, 4 modes: PASS (1182 resolved heights agree; 18 with | |R|^2-1 | < 1e-10 (near A, high m) not resolvable in double precision)
[Z4-c] slow turning: the largest gain over omega < m Omega tends to 8 pi beta (m V - x*) x*^(2m)/((m!)^2 4^m), x* = 2 m^2 V/(2m+1), V = Omega a (so it grows like V^(2m+1)); for m=1 that is (8 pi/27) beta V^3: PASS (m1: rel err 9.7e-03 (Omega a=0.1), 1.3e-03 (Omega a=0.03); m2: rel err 2.2e-04 (Omega a=0.1), 3.4e-05 (Omega a=0.03); tol=1e-2 and falling; for comparison m=1 gains at V=1, 2: 1.059, 7.705)
[Z5-OP] the rotation operator: (d/dt + Omega d/dphi) on a winding-m mode equals the factor -i(omega - m Omega) used throughout (m = 1, 2, 3, 5): PASS (max rel dev 1.1e-09, tol 1e-7)
[Z5-a] [identity] the ring average of a field keeps exactly its m = 0 part, and the average of Omega d/dphi round a ring is zero (linear in the field): PASS (max |avg d/dphi| = 3.9e-16)
[Z5-NEG] [identity of the model code] the m = 0 (level round the axis) part of the field reflects the same at Omega = 0 and Omega = 7 and below one: CONFIRMED (|R_0| = [0.952, 0.8515, 0.7435])
[Z5-RING] the first version's step 'counting round the axis keeps only the level part, so rotation cannot act on counts made round the axis' fails for non-negative amounts: the ring total of psi^2 of a winding-1 pattern decays with the body at rest and grows above onset, at the rate of the top cavity frequency: CONFIRMED (rate at Omega=0: -0.05592 (Im omega -0.05514); at 1.25 Omega_c: +0.02149 (Im omega +0.02154); tol 2% relative)
(runtime 36.6 s)
SUMMARY Track 3 Part B: 39/39 checks passed
runner: track3_partB_rotation.py exit code 0
runner: total runtime 174.9 s
SUMMARY Track 3: 87/87 checks passed
```
