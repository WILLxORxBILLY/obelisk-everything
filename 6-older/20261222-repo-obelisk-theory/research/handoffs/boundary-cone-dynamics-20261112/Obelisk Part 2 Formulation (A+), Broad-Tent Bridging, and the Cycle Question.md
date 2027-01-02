# Obelisk Part 2: Formulation (A+), Broad-Tent Bridging, and the Cycle Question

Nov 11, 2026 · @William Miller

## Results in brief

Gradients alone do not break lock-in. A cycle needs a negative feedback circuit and an asymmetry that the coalition cannot remove. The synthetic runs show two ways to get both, and both need one more ingredient than the brief names.

- **Base model.** (A) has only positive cross-couplings. Its leading eigenvalue is real (-1.16 on the full cone system). It can lock in and show hysteresis. It cannot cycle.
- **Scalar gradient penalty.** A term in the squared gradient stays a gradient flow and freezes at a smoother equilibrium. Any even gradient term is absent from the Jacobian of a symmetric state.
- **Case C1.** A steep gradient penalty on a narrow coalition turns structure into an inhibitor. It gave a bounded cycle (period 0.72) only with a threshold-like response. A smooth penalty never cycled. With replicator nodes, the result was lock-in or permanent collapse.
- **Case C2.** The directed loop rotates only with a global budget. With budget 0.6 it gave a clean rotation in the repo direction (period 2.60 to 2.86). Without a budget the loop works the surface into symmetry and freezes.
- **Owner hypothesis.** It holds in this form: a surface worked into symmetry is stable, and a surface that stays uneven is not.
- **Broad tent.** Own-cast gating with a bounded bridging factor ends return without cast. Free-riding becomes a coordination problem. A narrow seed died and a broad band lived on the same surface.
- **Apex.** The band y > 0.5 keeps its 6% area share of work under a uniform lattice. The leverage weight moves that share between 6% and 62%.
- **Envelope.** Mean departure sees an in-phase pulse (ripple 37%). It is blind to smooth rotation (ripple below 2%).

No governing law is chosen. Section 6 lists the nine choices that remain.

## 1. Part 1-to-repo reconciliation

No Part 1 result is reversed by the confirmed specs. One sign changes (the loop direction), one risk becomes a consistency property (iv), and one trap closes (the null cone).

Tags: **\[EL\]** Established Literature, **\[FCB\]** Formal Candidate Bridge, **\[AB\]** Analogy / Where It Breaks.

| Item | Part 1 assumption | Confirmed spec | Effect on Part 1 |
| --- | --- | --- | --- |
| A1 coordinates | eta in \[0,1\], eta = (1 - y)/2, base radius R | Depth D = 1 - y in \[0,2\]. Metric coordinates give a 45 degree cone, base radius 2. | Confirmed with R = 2 and eta = D/2. All area fractions stay eta squared. \[FCB\] |
| A1 measure | d-mu = sqrt(2) R^2 eta d-eta d-phi | d-mu = sqrt(2) D dD d-phi = sqrt(2) (1 - y) dy d-phi. Total area 4 sqrt(2) pi = 17.77. | Same law. The upper half (y > 0) holds 25%. The band y > 0.5 holds 6.25%. \[EL\] |
| A1 circumference | Read "2 pi y" as 2 pi R eta | Metric: 2 pi (1 - y). Drawn (c = 1/2): pi (1 - y). | Confirmed. The drawn cone has half-angle 26.57 degrees and area sqrt(5) pi = 7.02. Fractions do not change. \[EL\] |
| A1 which coordinates measure d | Not decided | Owner ruling: 3D Euclidean cone. Drawn or metric is not stated. | Open choice. This report uses metric coordinates so that d and the Minkowski form use the same axes. |
| Lean geometry | Not available | Solid cone, base radius 1, height 1, volume pi/3 | The same 45 degree cone at half scale. Use cone height H as the length unit and the two agree. \[FCB\] |
| Null cone trap (vii) | Zero area if the surface is null | Surface is Euclidean for casting. Standing uses the Minkowski form. | Closed. The surface rho' = D is the null set of the form, but area is Euclidean by ruling. |
| Departure vs standing | Not linked | Both are defined on the same points | New exact link: xi^2 = 2 sqrt(2) d D\_s for an exterior point with foot depth D\_s. See Section 2. \[FCB\] |
| A2 levels tau | Milne parameter, axis time-like | tau = sqrt(-\<p,p>) inside, de Sitter standing outside | Confirmed. (A+) keeps sigma on the surface, so tau is an observable only. |
| A3 loop direction | q to q+1, phi increasing | 0 to 270 to 180 to 90 to 0 degrees: phi decreasing | Sign flip only. The directed coefficient changes sign. Rotation has d-phi/dt < 0. Thresholds and periods do not change. \[FCB\] |
| A3 pole labels | Four generic sectors | 0 outer, 90 output, 180 inner, 270 input. Poles were an agent placement. | In the owner's words the loop is: outer, input (work starts), inner, output (work ends), outer. |
| A4 W-083 | Energy, length, time only | No human domain needed | (A+) is fully dimensionless. See the group table in Section 2. |
| W-016 | sigma on the surface or inside | "Nothing can be placed inside the cone" is on record | (A+) keeps sigma on the surface. No interior point is needed. |
| Risk (i) base dominance | Top risk | Owner prior: material conditions are the most persuasive | Accepted as a feature. The remaining risk is apex starvation. Section 4 gives its exact scaling. |
| Risk (ii) runaway | Not a freeze if structure decays | No change | Holds. Addition C1 adds a bounded absorption-runaway branch. Section 3. |
| Risk (iii) kernel collapse | Rank loss for far nodes | No change | Holds. Addition A adds a Laplacian regularizer but does not restore rank. |
| Risk (iv) non-identifiability | Risk | Theorem 6.1 and Lemma 2 prove the same fact for standing | Reclassified: consistency property. Do not claim interior recovery from surface data alone. \[FCB\] |
| Risk (v) energy and units | Book all sinks | No change | Holds. Addition B adds one rule: the bridging factor is at most 1. Section 2. |
| Trap (vi) free-riding | Linear reflection gives a pure externality | Owner broad-tent rule | Replaced by a coordination problem. Section 4. |
| Trap (viii) spurious gain | Dicke-type caveat | No change | Holds. The bounded bridging factor prevents it. |
| L2, L3 | Not defined | L2 activation, L3 signed envelope contraction | Candidate definitions in Section 2. A new limit: mean departure is blind to pure rotation. |
| C-036, C-038 | Not available | Quiet spans are maintained loops. Pulsating envelope of nested cycles. | A slow-fast cycle matches both. Section 3. |

Numbering note: the brief calls the kernel spectrum "Stress-Test 3". In Part 1 the spectrum is Test 2 and the PSD and reciprocity audit is Test 3. This report answers both.

## 2. Extended Formulation (A+)

(A+) is a closed system with two state fields: node intensity u\_i(t) on the fixed lattice and structure sigma(s,t) on the cone surface. No interior point is used (W-016). This is a candidate specification. It does not choose a law.

### 2.1 Geometry

A surface point is s = (D, phi) with D = 1 - y. The unrolled surface is a flat sector with slant radius sqrt(2) D and total angle sqrt(2) pi (254.6 degrees). \[EL\]

```latex
d\mu = \sqrt{2}\, D\, dD\, d\varphi, \qquad |\partial A| = 4\sqrt{2}\,\pi
```

An exterior point (D, rho', phi) with rho' > D has departure d, foot depth D\_s and standing xi. The last equality is the exact link between the Euclidean cast geometry and the Minkowski standing. \[FCB\]

```latex
d = \frac{\rho' - D}{\sqrt{2}}, \qquad D_s = \frac{\rho' + D}{2}, \qquad \xi^2 = \rho'^2 - D^2 = 2\sqrt{2}\; d\, D_s
```

At equal standing, departure scales as 1/D\_s. A point with the same standing is tight against the base and loose near the apex.

### 2.2 State equations

Irradiance. K\_i is the landing density of the cast of node i. Its footprint radius is a\_0 + d\_i tan(beta). n\_i is the number of nodes at site i. \[FCB\]

```latex
E(s,t) = \sum_i n_i\, K_i(s)\, u_i(t), \qquad \int K_i\, d\mu \le e^{-\kappa d_i}
```

Surface split. Each factor is at most 1, so the conservation rule rho + alpha = 1 holds at each patch. \[FCB\]

```latex
\rho_{\mathrm{eff}} = \rho_A(\sigma)\;\chi_c[E]\;\Gamma(|\nabla_{\partial A}\sigma|), \qquad \alpha = 1 - \rho_{\mathrm{eff}}
```

Nodes. Return is gated by the node's own cast. L is the lattice Laplacian (Addition A). The term with beta\_c is the directed loop term (Addition C2). \[FCB\]

```latex
\varepsilon\, \dot u_i = u_i\big[\, b\, r_i + \beta_c\, \ell\, \partial_\varphi \sigma(s_i) - c - \gamma u_i - \kappa_b M \,\big] + \nu + \varepsilon D_u (L u)_i, \qquad r_i = e^{-\kappa d_i}\!\int K_i\, \rho_{\mathrm{eff}}\, d\mu
```

Structure. Absorbed work builds structure. Structure decays in one time unit. \[FCB\]

```latex
\partial_t \sigma = k\,(1 - \rho_{\mathrm{eff}})\,E - \sigma + D_\sigma\, \Delta_{\partial A}\, \sigma
```

Closures. The first is the Part 1 reflectance. The second is the even gradient factor (Addition C1). The third is one of four bridging options (Addition B).

```latex
\rho_A = \rho_{\min} + (\rho_{\max}-\rho_{\min})\frac{\sigma^n}{\sigma^n + 1}, \qquad \Gamma(g) = \frac{1}{1 + (g/g_c)^m}, \qquad \chi_c = \chi_0 + (1-\chi_0)\big(1 - e^{-A_{\mathrm{cl}}(s)/A_*}\big)
```

A\_cl(s) is the area of the connected lit cluster that contains s. A patch is lit when E > E\_on.

The sign of the loop term follows THE-SPACE section 9. Positive beta\_c lets structure at larger phi raise the incentive at smaller phi. The pattern then moves 0, 270, 180, 90 degrees.

### 2.3 Dimensionless groups (W-083)

Length unit: cone height. Time unit: structure decay time T\_d. Structure unit: the half-saturation value of rho\_A. Cast unit: c / gamma.

| Group | Meaning | Addition |
| --- | --- | --- |
| epsilon | Node response time / structure decay time | (A) |
| kappa | Optical depth of the medium per unit length | (A) |
| tan(beta), a\_0 | Cast aperture and minimum footprint | (A) |
| b / c | Return of a fully reflected cast / cost of the cast | (A) |
| k | Structure built per unit absorbed work in one decay time | (A) |
| rho\_min, rho\_max, n | Reflectance floor, ceiling, steepness | (A) |
| nu | Node floor (prevents the absorbing state u = 0) | (A) |
| D\_sigma | Surface diffusion of structure | (A) |
| D\_u | Lateral coupling on the lattice | A |
| chi\_0, E\_on, A\_\* / area | Bridging floor, lit threshold, tent scale | B |
| g\_c, m | Gradient scale and steepness of the even penalty | C1 |
| beta\_c | Directed loop coupling | C2 |
| kappa\_b | Global budget (inhibition by total cast M) | C2 support |

### 2.4 Energy accounting

Each unit of cast from node i is fully booked. \[FCB\]

```latex
1 = \underbrace{(1 - e^{-\kappa d_i})}_{\text{medium, outbound}} + \underbrace{e^{-\kappa d_i} - \textstyle\int K_i\,d\mu}_{\text{wash-past}} + \underbrace{\textstyle\int K_i\,\rho_{\mathrm{eff}}\,d\mu}_{\text{reflected}} + \underbrace{\textstyle\int K_i\,(1-\rho_{\mathrm{eff}})\,d\mu}_{\text{absorbed}}
```

The reflected part splits into returned (factor e^{-kappa d}) and lost in the medium on the way back. The absorbed part splits into structure and heat. The testbed closes this budget to 4e-16.

Two terms change incentives and carry no energy in this specification: the loop term and the budget term. If the owner wants them to carry energy, each needs its own source and sink.

### 2.5 What Addition A changes

Addition A was analysed, not run. All testbed runs use D\_u = 0.

- **Linear stability (Part 1 Test 1).** Diffusive coupling subtracts D\_u k^2 from the growth rate of wavenumber k. The overlap kernel has a non-negative symbol with its maximum at k = 0. The first unstable mode stays the longest wave. Diffusion alone gives one large coalition, not clusters. \[FCB\]
- **Wave term.** A telegraph term tau\_u u\_tt + u\_t gives damped waves with speed sqrt(D\_u / tau\_u). The instability threshold does not change. A wave term adds ringing, not sustained cycles. \[EL, Cattaneo telegraph equation\]
- **Conserved transport.** If excitation moves between sites and total cast is conserved, the growth rate is zero at k = 0 and has its maximum at a finite k. This gives clusters that coarsen. The correct geometry is then Wasserstein-Fisher-Rao, as Part 1 predicted. \[EL, Chizat et al. 2018\] \[FCB\]
- **Kernel spectrum (Part 1 Test 2).** The overlap kernel does not change. The linear-relaxation steady state becomes kernel ridge regression with a graph-Laplacian regularizer. \[EL, Belkin, Niyogi, Sindhwani 2006\]
- **PSD and reciprocity (Part 1 Test 3).** PSD holds. A symmetric lattice coupling keeps reciprocity. A directed coupling breaks it by design.

### 2.6 Observables L2 and L3

Candidate L2 is total cast M. Candidate L3 is the rate of contraction of the excitation-weighted mean departure. \[FCB\]

```latex
M = \sum_i n_i u_i, \qquad \bar d = \frac{1}{M}\sum_i n_i u_i d_i, \qquad L_3 = -\frac{d}{dt}\ln \bar d
```

For the replicator part, the Price equation gives the exact rate. The envelope contracts only when growth is negatively correlated with departure. \[EL, Price 1970\]

```latex
\frac{d\bar d}{dt} = \mathrm{Cov}_u\!\left(d_i,\; \dot u_i / u_i\right) + \frac{D_u}{M}\sum_i u_i\,(L d)_i
```

Three limits apply.

- L2 can be high while L3 is zero. This is the case when growth does not depend on departure. It matches the owner note on activation that burns as noise.
- (A+) has no opposition variable. L2 as total cast cannot separate support from vehement opposition. This is an open question.
- Mean departure is blind to smooth rotation around the cone. Section 3.6 gives the numbers.

## 3. The cycle question

Uneven gradients do not break lock-in on their own. A cycle needs a negative feedback circuit and an asymmetry that the coalition cannot work out. The even gradient term gives this only with a steep threshold. The directed loop term gives this only with a global budget.

### 3.1 Why (A) cannot cycle

All cross-couplings of (A) are non-negative: more structure gives more return, and more cast gives more structure. \[FCB\]

```latex
J = \begin{pmatrix} \partial \dot u/\partial u & \partial \dot u/\partial \sigma \\ \partial \dot \sigma/\partial u & \partial \dot \sigma/\partial \sigma \end{pmatrix}, \qquad \text{sign pattern} \begin{pmatrix} - & + \\ + & - \end{pmatrix}
```

Three established results follow.

- A matrix with non-negative off-diagonal entries has a real leading eigenvalue. Stability is lost only through a real eigenvalue. A Hopf bifurcation cannot be the first instability. \[EL, Perron-Frobenius for Metzler matrices\]
- A cooperative irreducible system has no attracting periodic orbit. Almost all bounded orbits converge to equilibria. \[EL, Hirsch 1985; Smith 1995\]
- A stable periodic orbit needs a negative circuit in the Jacobian. A positive circuit gives multistability. \[EL, Gouze 1998; Snoussi 1998\]

The testbed confirms this on the full cone system (256 variables). The smallest off-diagonal entry is 0.0. The leading eigenvalue is real: -1.161 for one lattice law and -1.215 for the other.

### 3.2 Scalar gradient terms

Three statements hold for any term built from the magnitude of the gradient.

1. **Variational penalty.** If the term comes from a functional F, the flow is relaxational. F decreases and the system freezes at a smoother equilibrium. This includes the anti-diffusion plus fourth-order case (Swift-Hohenberg type). \[EL, Cross and Hohenberg 1993\]
2. **Uniform state.** A term that is even in the gradient is second order around a uniform state. It does not enter the Jacobian. It cannot change the stability of a symmetric state. \[FCB\]
3. **Ring.** For a scalar equation on the azimuth ring with a term h(sigma) times the squared gradient, a rotating wave has speed zero. All orbits then converge to equilibria. \[FCB with EL, Fiedler and Mallet-Paret 1989\]

```latex
\frac{dF}{dt} = -\int \Big(\frac{\delta F}{\delta \sigma}\Big)^2 d\mu \le 0, \qquad c \oint e^{2H(U)}\, U'^2\, d\varphi = 0 \;\Rightarrow\; c = 0, \quad H' = h
```

The answer to the direct question is yes: a pure scalar gradient term freezes at a smoother equilibrium.

### 3.3 Case C1: the even term as an inhibitor

C1 can cycle when it acts on a narrow coalition. There the edge gradient scales with the structure itself. Effective reflectance then rises and falls with structure. On the falling branch, structure inhibits return. This is the negative circuit. \[FCB\]

Reduced model for one coalition patch (U is coalition activity, S is a sigmoid of width Delta):

```latex
\varepsilon\, \dot U = -U + S\!\Big(\frac{\rho_e(\sigma)(a + wU) - \theta}{\Delta}\Big), \qquad \dot \sigma = k\,(1 - \rho_e(\sigma))\,U - \sigma, \qquad \rho_e = \rho_A(\sigma)\,\Gamma(\sigma)
```

Jacobian at a fixed point, with fast self-gain G = S' w rho\_e / Delta:

```latex
J = \begin{pmatrix} (G - 1)/\varepsilon & S'(a + wU)\,\rho_e'/(\varepsilon\Delta) \\ k\,(1 - \rho_e) & -k\,U\,\rho_e' - 1 \end{pmatrix}
```

- Rising branch (rho\_e' > 0): J12 J21 > 0. The eigenvalues are real. Only lock-in and hysteresis occur.
- Falling branch (rho\_e' < 0): J12 J21 < 0. Complex eigenvalues are possible.
- Hopf condition: trace = 0 with determinant > 0.

```latex
\frac{G - 1}{\varepsilon} + k\,U\,|\rho_e'| - 1 = 0, \qquad \Lambda \equiv -\frac{d\ln\Gamma/d\sigma}{d\ln\rho_A/d\sigma} > 1
```

The state is bounded: U stays in \[0,1\] and sigma stays below k. With a single unstable fixed point, a limit cycle exists. \[EL, Poincare-Bendixson\]

Results of the reduced runs (a = 2, w = 3, theta = 1.2, k = 6, Delta = 0.2, m = 4):

| Gradient scale g\_c | Result | Evidence |
| --- | --- | --- |
| Infinite, 4 | Bistable lock-in | Real eigenvalues |
| 3 | Damped ringing, then freeze | Eigenvalues -0.65 +/- 3.70i (epsilon = 0.2) |
| 2.8 to 2.6 | Hopf point | Trace changes from -2.18 to +0.64 |
| 2.5, 2.0, 1.5 | Limit cycle | Amplitude 0.4 to 0.8, period 0.5 (epsilon 0.02) and 1.4 (epsilon 0.2) |
| 1.0, 0.7 | Collapse to no coalition | Only the dead state is left |

Three conditions limit this result.

- **Steepness.** With m = 1 (smooth) there is no cycle at any g\_c. With m = 2 there is one narrow window. With m of 3 or more the window is g\_c = 1.5 to 2.5. C1 needs a threshold-like fold.
- **Node response law.** With replicator nodes, as in Part 1 (A5), collapse is terminal. The reduced replicator scans gave 1 cycle in 157 cells. The cone-surface runs with replicator nodes gave lock-in, an eroded equilibrium, or collapse in all 34 runs.
- **Spreading.** If the coalition can spread, it works the surface into symmetry. The gradient goes to zero and the system freezes. Section 3.5 shows this.

### 3.4 Case C2: the directed 4-pole loop

A directed loop does not rotate by default. For four sectors with self term c0, upstream term c+, downstream term c- and opposite term c2, the modes are: \[FCB\]

```latex
\lambda_0 = c_0 + c_+ + c_- + c_2, \qquad \lambda_2 = c_0 - c_+ - c_- + c_2, \qquad \lambda_{\pm 1} = c_0 - c_2 \pm i\,(c_+ - c_-)
```

- With nearest-neighbour coupling of one sign, a real mode leads. Directed excitation gives uniform growth. Directed inhibition gives the static pattern of opposite poles (0 and 180 against 90 and 270). This agrees with the four-species result that even cycles form alliances. \[EL, Case, Durney, Pleimling, Zia 2010\]
- The rotating mode leads only under this condition:

```latex
c_2 < 0 \quad\text{and}\quad 2c_2 < c_+ + c_- < -2c_2, \qquad \omega = |c_+ - c_-|
```

In words: opposite poles must inhibit each other, and the two directions must differ. A global budget gives the inhibition. I checked the eigenvalues numerically for four cases.

The gradient form of the loop term carries its own negative circuit. A sector with more structure than its upstream neighbour loses incentive. For the mode m = 1 the Hopf threshold is: \[FCB\]

```latex
x_c = \frac{\mathrm{tr}^2}{2}\Big(1 + \sqrt{1 + 4\det/\mathrm{tr}^2}\Big), \qquad x = J_{21}\,\frac{S'\beta_c}{\varepsilon\Delta}, \qquad \omega_c = \frac{x_c}{|\mathrm{tr}|}
```

Here tr and det belong to the uniform state without the loop. The threshold scales as 1/epsilon unless the fast gain G is near 1.

| Test | Prediction | Simulation |
| --- | --- | --- |
| Threshold beta\_c near the fold | 18.07 | No cycle at 0.9 times; cycle at 1.1 times |
| Period at threshold | 0.398 | 0.404 |
| Direction | Larger phi leads by a quarter cycle | Leads 0, 0.25, 0.50, 0.75: order 0, 270, 180, 90 degrees |
| Up to 10 times threshold | Bounded | Bounded, period variation below 0.6% |
| Saturated lock-in, no budget, beta\_c 0.1 to 8 | No Hopf in reach | No cycle; the surface symmetrizes and freezes |

### 3.5 Regime map from the ring testbed

The ring tier uses four sectors with the true neighbour difference as the gradient. Section 5 gives the parameters.

| Case | Result | Numbers |
| --- | --- | --- |
| No C terms | Lock-in in one sector | Amplitude 0.00 |
| C1 (g\_c = 2), coalition cannot spread | Pulsating cycle | Period 0.72; total-cast ripple 198%; mean-departure ripple 37% |
| C1 too strong (g\_c = 1.2) | Collapse | All sectors at the floor |
| C1 + loop, no budget | Symmetric lock-in | All four sectors equal at 1.55 |
| C1 + loop + budget 0.6 | Rotating cycle | Period 2.60; quarter-cycle leads; ripple 36% and 59% |
| Loop + budget 0.6, no C1 | Rotating cycle | Period 2.86; quarter-cycle leads; ripple 29% and 64% |
| C1 + reciprocal coupling + budget 0.6 | Static lock-in | One sector at 0.58 |
| Loop + budget 1.0 | Collapse | All sectors at the floor |

Answer to the direct question:

- **Lock-in:** no negative circuit, or the coalition spreads until the gradient is zero.
- **Clean bounded cycle:** (a) a steep even penalty on a coalition that cannot spread, or (b) the directed loop with a budget that forbids the all-on state and permits one sector.
- **Collapse:** penalty or budget too strong. With replicator nodes, collapse is permanent.
- **Incoherent state:** not seen. Period variation stayed below 0.7% in all runs. Two-variable reductions cannot be chaotic. An extended surface can lose a synchronous cycle through the Benjamin-Feir instability. I did not test this. \[EL, Aranson and Kramer 2002\]

The owner hypothesis holds in this form: a surface that is worked into symmetry is stable, and a surface that stays uneven is not. The hypothesis does not replace a slow inhibitor. It names one: structure itself, on the falling branch.

### 3.6 What the cycles mean for C-038

The two cycle types give different envelopes.

- **In-phase cycle (C1).** The whole coalition pulses. Total cast and mean departure pulse at the cycle period. This is a pulsating envelope.
- **Rotating cycle (C2).** For four equal sectors, total cast and mean departure contain only the fourth harmonic. The testbed measured an envelope period of exactly 0.25 cycle. With smooth pulses the ripple was 0.2% to 1.7%. With sharp pulses it was 36%. \[FCB\]
- **Quiet spans (C-036).** A slow-fast cycle has a long slow phase on a stable branch and a fast jump at the fold. This matches "in equilibrium until it is very evidently not". \[EL, Krupa and Szmolyan 2001\]

A rotating cycle with smooth pulses is invisible in mean departure. An envelope observable for rotation needs a per-pole measure.

## 4. Broad-tent and base-vs-apex audit

Own-cast gating with a bounded bridging factor removes return without cast in every regime. What remains is a coordination problem with a tipping coverage. The apex keeps its area share of work, and a different lattice law or leverage weight changes that share more than any other choice.

### 4.1 What happens to free-riding

The selfish payoff of node i is: \[FCB\]

```latex
U_i = u_i\,(b\, r_i - c) - \tfrac{\gamma}{2} u_i^2, \qquad r_i = e^{-\kappa d_i}\!\int K_i\; \rho_A\, \chi_c[E]\, \Gamma\; d\mu
```

- **No return without cast.** U\_i = 0 when u\_i = 0. This is exact. Each node needs its own cast.
- **Complementarity.** The cross-partial is non-negative when bridging rises with irradiance. The game is supermodular. It has a largest and a smallest equilibrium, and best-response dynamics are monotone. \[EL, Topkis 1979; Milgrom and Roberts 1990\]

```latex
\frac{\partial r_i}{\partial u_j} = e^{-\kappa d_i}\!\int K_i\, \rho_A\, \frac{\partial \chi_c}{\partial E}\, K_j\; d\mu \;\ge\; 0
```

- **The Gram kernel returns.** Through structure, the slow complementarity matrix is an overlap kernel with weight d(rho\_eff)/dE. The Part 1 kernel is now the Hessian of complementarities. \[FCB\]
- **Not a potential game.** The cross-partials are not symmetric in general. The dynamics are still cooperative, so Section 3.1 applies: bridging alone gives no cycles.
- **Under-provision stays.** A node that opens a channel is not paid for the gain of the others. Equilibrium cast is below the joint optimum. \[EL\]

### 4.2 The threshold

Let m(chi) = b r - c be the entry margin of a node at bridging level chi. Three regimes exist. \[FCB\]

| Cost regime | Game | Result |
| --- | --- | --- |
| Margin positive at chi\_0 | No coordination problem | All nodes cast. Bridging is a bonus. |
| Margin negative at chi\_0, positive at 1 | Assurance game | No coalition and broad tent are both stable. A tipping coverage p\* separates them. |
| Margin negative at 1 | No game | No coalition holds. |

The tipping coverage depends on the form of the bridging gain.

- **Giant-component gain.** Complementarity is zero below the percolation threshold p\_c of the patch lattice and is strongest just above it. In 2D the giant component grows with exponent 5/36, which is close to a step. The tipping coverage sits just above p\_c: 0.500 for a triangular site lattice, 0.593 for a square one. \[EL, Stauffer and Aharony 1994\] These values are from the literature. I did not run this form.
- **Own-cluster-area gain (testbed form).** Complementarity exists at all coverages. The tipping coverage is where the margin crosses zero.

Testbed entry margin for a base node, with built structure, against the number of lit sectors out of 8:

| Lit sectors | 1 | 2 | 3 | 4 | 5 | 6 | 7 | 8 |
| --- | --- | --- | --- | --- | --- | --- | --- | --- |
| b = 3.0 | 0.38 | 0.63 | 0.77 | 0.86 | 0.90 | 0.93 | 0.94 | 0.95 |
| b = 2.0 | -0.08 | 0.08 | 0.18 | 0.24 | 0.27 | 0.28 | 0.30 | 0.30 |
| b = 1.7 | -0.22 | -0.08 | 0.00 | 0.05 | 0.08 | 0.09 | 0.10 | 0.11 |
| b = 3.0, no bridging | 0.97 | 0.97 | 0.97 | 0.97 | 0.97 | 0.97 | 0.97 | 0.97 |

Without bridging the margin does not depend on the others. That is the Part 1 free-riding case. With bridging the margin rises with coverage. The tipping coverage is 1 to 2 sectors at b = 2.0 and 3 sectors at b = 1.7.

Dynamic runs with bridging at b = 3.0 show the assurance game:

| Start | Surface | Result |
| --- | --- | --- |
| Narrow seed (2 patches) | Built | Dies. Total cast falls to the floor (0.20). |
| Broad band (lower half of the cone) | Built | Lives and spreads. Total cast 109.8. |
| Broad band | Unworked | Dies. Irradiance falls below the lit threshold at t = 0.9 and bridging is lost. |
| Uniform (all nodes) | Unworked | Lives. Total cast 62.8. |

The third row is a bootstrap deficit. On an unworked surface the return is below cost. A coalition must cast at a loss until structure is built. Breadth and built structure are both necessary.

### 4.3 Base against apex

The band y > 0.5 (D < 0.5) is the test band. Its share of work depends on two choices: the leverage weight and the lattice density law.

Share of the band under four leverage weights w(D), for uniform irradiance: \[FCB\]

| Leverage weight | Meaning | Share of band y > 0.5 |
| --- | --- | --- |
| 1 | Area | 6.25% |
| 1 - D^2/4 | Area of the surface that rests below the level | 12.1% |
| 1 / D | Per-height normalization | 25.0% |
| 1 / D^2 (cutoff at D = 0.05) | Equal weight per octave of depth | 62.4% |

Lattice density, measured in the baseline scenario:

| Lattice law | Apex share of absorbed work | Apex / base irradiance | Apex / base structure |
| --- | --- | --- | --- |
| Equal nodes per (D, phi) cell | 14.96% | 4.07 | 7.61 / 2.94 |
| Equal nodes per unit of surface | 6.08% | 0.91 | 2.90 / 3.06 |

A finer Monte Carlo check with a lattice that is uniform in space gave these irradiance ratios at D = 0.1 against D = 1.2: 0.34 with no attenuation, 0.40 at kappa = 0.5, and 0.64 at kappa = 2. The fitted exponent near the apex is 0.44.

These results answer the question in the brief.

- **The base allows broad coalitions.** It holds 75% of the area and the bridging gain grows with lit area. This agrees with the owner prior.
- **The apex is not starved to zero.** Per unit area, apex irradiance is 34% to 64% of the base value for a uniform lattice. Close-in casts land there with full capture. Stronger attenuation makes the profile flatter, because far casts stop counting at all levels.
- **Correction.** In the interim summary I estimated that apex irradiance scales linearly with depth. The measured exponent is 0.44. The apex loss is smaller than that estimate.
- **Leverage decides.** With area weight the apex holds about 6% of the work. With per-height weight it holds 25%. If leverage scales with how much rests on a level, the choice of w(D) is a governing-law decision.

Reach in the two geometries: a cast lands on the band D < D\_0 when its footprint radius is below about D\_0. This gives a departure limit, and through Section 2.1 a standing limit that shrinks with depth. \[FCB\]

```latex
d \lesssim \frac{D_0 - a_0}{\tan\beta}, \qquad \xi \lesssim \sqrt{2\sqrt{2}\; d\, D_0}
```

### 4.4 Bridge leverage of the apex

The geodesic distance between opposite poles at depth D is 2.53 D. Near the apex, the four pole neighbourhoods are adjacent. \[FCB\]

```latex
\mathrm{dist}(0^\circ, 180^\circ) = 2\sqrt{2}\, D\, \sin\!\Big(\frac{\pi}{2\sqrt{2}}\Big) = 2.53\, D
```

A coalition that reaches the apex connects all four poles at a cost that scales with D. Under a giant-component or algebraic-connectivity gain, the apex has bridge leverage that its area does not show. This is a candidate mechanism for constitutive leverage. I did not test it numerically.

## 5. Synthetic testbed

The testbed is one Python file, `obelisk_testbed.py` (117 lines, NumPy and SciPy only). It ran end to end in less than 5 minutes. The energy budget closed to 4e-16 in all cone runs. It uses no data and fits nothing.

The file has two tiers, because one result of this pass is that the node response law decides the outcome.

- **Tier 1, cone surface.** 64 surface patches (8 depth rings by 8 sectors), 192 lattice sites (3 departure shells), replicator nodes as in Part 1 (A5). Scenarios 1 and 2.
- **Tier 2, 4-pole ring.** 4 sectors at 0, 90, 180, 270 degrees, 2 departure shells, thresholded node response. Scenario 3.

### 5.1 Parameters (all dimensionless)

| Tier 1 parameter | Value | Tier 2 parameter | Value |
| --- | --- | --- | --- |
| Departure shells d | 0.15, 0.5, 1.2 | Departure shells d | 0.15, 1.0 |
| Aperture tan(beta), minimum footprint a\_0 | 0.5, 0.18 | Shell attenuation | 0.95, 0.6 |
| Extinction kappa | 0.4 | Own return a, coalition gain w | 2.0, 3.0 |
| rho\_min, rho\_max, n | 0.1, 0.9, 2 | rho\_min, rho\_max, n | 0.1, 0.9, 2 |
| epsilon | 0.1 | epsilon | 0.05 |
| b, c, gamma, nu | 3.0, 1.0, 1.0, 0.001 | Threshold theta, width Delta | 1.2, 0.2 |
| Structure gain k, D\_sigma | 3.0, 0.02 | Structure gain k | 6.0 |
| Bridging chi\_0, E\_on, A\_\* | 0.2, 0.3, 4.0 | Gradient g\_c, steepness m | 2.0, 4 |
| Lattice coupling D\_u | 0 | Loop beta\_c, budget kappa\_b | 1.0, 0.6 |
| Time step, horizon | 0.004, 30 (12 for scenario 2) | Time step, horizon | 0.0005, 40 |

### 5.2 Scenarios and results

| Scenario | Setup | Pass condition | Result |
| --- | --- | --- | --- |
| S1 symmetric baseline | No additions. Uniform start. Two lattice laws. | Steady state. Real leading eigenvalue. Budget closes. | Pass. Eigenvalue -1.161 and -1.215, both real. Minimum off-diagonal entry 0.0. Residual 4e-16. |
| S2a narrow seed | Bridging on. Built surface. 2 patches cast. | Coalition dies. | Pass. Total cast 0.20 (floor). |
| S2b broad band | Bridging on. Built surface. Lower half casts. | Coalition lives. | Pass. Total cast 109.8. |
| S2c broad band, unworked | Same band, no structure at start. | Reported, no condition. | Dies. Bootstrap deficit. |
| S2d uniform, unworked | All nodes cast, no structure. | Reported, no condition. | Lives. Total cast 62.8. |
| S2 entry margin | Margin against lit sectors, 3 values of b. | Rises with coverage. Flat without bridging. | Pass. See the table in Section 4.2. |
| S3a no C terms | One sector seeded. | Lock-in. | Pass. Amplitude 0.00. |
| S3b C1, narrow | g\_c = 2, no coupling. | Bounded cycle. | Pass. Period 0.72. Ripple 198% (cast), 37% (mean departure). |
| S3c C1 too strong | g\_c = 1.2. | Reported. | Collapse. |
| S3d C1 + loop | No budget. | Reported. | Symmetric lock-in at 1.55 in all sectors. |
| S3e C1 + loop + budget | beta\_c = 1.0, kappa\_b = 0.6. | Rotation in the repo direction. | Pass. Period 2.60. Leads 0, 0.25, 0.50, 0.75. Envelope period 0.25 cycle. |
| S3f loop + budget | No C1. | Reported. | Rotation. Period 2.86. Same direction. |
| S3g reciprocal + budget | Symmetric coupling in place of the loop. | No rotation. | Pass. Static lock-in. |

Direction check for S3e: sector q+1 leads sector q by a quarter cycle. The peak order in time is 90, 0, 270, 180 degrees. This is the loop 0, 270, 180, 90 of THE-SPACE section 9.

### 5.3 What the testbed does not cover

- Addition A. All runs use D\_u = 0. The switch is in the file.
- The C1 term on the cone tier. Development runs with replicator nodes gave lock-in, an eroded equilibrium, or collapse in 34 runs. I removed the term from tier 1 to keep the file short.
- The giant-component, algebraic-connectivity and conductance forms of bridging. The file uses own-cluster area.
- The budget term on the cone tier.
- Noise. All runs are deterministic.

The numbers in Sections 3.3 and 3.4 (reduced model, Hopf threshold) and the Monte Carlo check in Section 4.3 come from separate short scripts. They are not in the delivered file.

## 6. Open decisions, caveats, references

Nine choices decide the behaviour of (A+). This report does not make them.

### 6.1 Decisions for the owner

| Decision | Options | What it decides |
| --- | --- | --- |
| Node response law | Replicator (growth in proportion to cast) or thresholded response | If collapse is permanent. If C1 can cycle at all. |
| Meaning of "symmetry" | Azimuthal only, or full uniformity | The cone has a built-in base-to-apex gradient. Under full uniformity, C1 is never fully at rest. |
| Reading of the gradient hypothesis | Local gradient on the surface, or a nonlocal field from the azimuthal moments of structure | A local term acts at coalition edges only. A moment term acts on all nodes. |
| Even or odd coupling | C1 (magnitude), C2 (direction along the loop), or both | Pulsation or rotation. Section 3.6. |
| Global budget | None, or inhibition by total cast | Rotation needs it. Without it the loop symmetrizes and freezes. |
| Bridging form | Own-cluster area, giant component, algebraic connectivity, conductance | Where the tipping coverage is. If the apex has bridge leverage. |
| Leverage weight w(D) | Area, rest-below, per-height, per-octave | Apex share of work: 6% to 62%. |
| Lattice density law | Per cell or per unit of surface | Apex share of absorbed work: 15% or 6%. |
| Coordinates for departure | Metric (45 degrees) or drawn (c = 1/2) | All departures and footprints. Area fractions do not change. |

Two more questions are open.

- Does C-038 mean an in-phase pulse, a rotation, or both? Mean departure sees the first and not the second.
- Does L2 need an opposition variable? (A+) has none.

### 6.2 Caveats

- The cycle results come from reduced models (2 and 8 to 12 variables) at the stated parameters. They prove that the mechanisms exist and where they fail. They do not map the full parameter space.
- The theorems in Section 3.1 and 3.2 are exact for the stated structure. The identity for the ring in 3.2 is my derivation and needs an independent check.
- Addition A, the giant-component gain, the moment reading of the gradient, and the apex bridge leverage are analysed and not run.
- Percolation thresholds and exponents are from the literature for infinite lattices. A surface with 64 patches will show a smeared threshold.
- I cited the references below from memory. I did not open them again in this pass.

### 6.3 References

- Angenent, S., Fiedler, B. (1988). The dynamics of rotating waves in scalar reaction diffusion equations. Trans. AMS 307, 545.
- Aranson, I., Kramer, L. (2002). The world of the complex Ginzburg-Landau equation. Rev. Mod. Phys. 74, 99.
- Belkin, M., Niyogi, P., Sindhwani, V. (2006). Manifold regularization. J. Mach. Learn. Res. 7, 2399.
- Biermann, L. (1950). Z. Naturforsch. 5a, 65.
- Case, S., Durney, C., Pleimling, M., Zia, R. (2010). Cyclic competition of four species. EPL 92, 58003.
- Chizat, L., Peyre, G., Schmitzer, B., Vialard, F.-X. (2018). An interpolating distance between optimal transport and Fisher-Rao metrics. Found. Comput. Math. 18, 1.
- Cross, M., Hohenberg, P. (1993). Pattern formation outside of equilibrium. Rev. Mod. Phys. 65, 851.
- Fiedler, B., Mallet-Paret, J. (1989). A Poincare-Bendixson theorem for scalar reaction diffusion equations. Arch. Rational Mech. Anal. 107, 325.
- Fruchart, M., Hanai, R., Littlewood, P., Vitelli, V. (2021). Non-reciprocal phase transitions. Nature 592, 363.
- Gouze, J.-L. (1998). Positive and negative circuits in dynamical systems. J. Biol. Syst. 6, 11.
- Granovetter, M. (1978). Threshold models of collective behavior. Am. J. Sociol. 83, 1420.
- Hirsch, M. (1985). Systems of differential equations that are competitive or cooperative II. SIAM J. Math. Anal. 16, 423.
- Krupa, M., Szmolyan, P. (2001). Relaxation oscillation and canard explosion. J. Differential Equations 174, 312.
- Milgrom, P., Roberts, J. (1990). Rationalizability, learning, and equilibrium in games with strategic complementarities. Econometrica 58, 1255.
- Price, G. (1970). Selection and covariance. Nature 227, 520.
- Smith, H. (1995). Monotone Dynamical Systems. American Mathematical Society.
- Snoussi, E. (1998). Necessary conditions for multistationarity and stable periodicity. J. Biol. Syst. 6, 3.
- Stauffer, D., Aharony, A. (1994). Introduction to Percolation Theory. Taylor and Francis.
- Swift, J., Hohenberg, P. (1977). Hydrodynamic fluctuations at the convective instability. Phys. Rev. A 15, 319.
- Topkis, D. (1979). Equilibrium points in nonzero-sum n-person submodular games. SIAM J. Control Optim. 17, 773.
