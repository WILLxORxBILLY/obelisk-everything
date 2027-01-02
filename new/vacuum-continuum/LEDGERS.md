# Measurement contract and units

## A deterministic source for the aperture

The integral in [Theorem A](CROSSINGS.md) can be implemented without sampling a real random variable. Divide each aperture into $s$ equal ordered microsteps. Enumerate **every** triple of centered midpoint offsets, including repeated sums with their multiplicity. Read the nearest held node at each resulting address. Sum and divide by $s^3$. Exact index arithmetic and comparison suffice at rational cut positions. Each bin of this scan is a separately declared operation. One may instead evaluate the piecewise cubic weights exactly if the task only requires the formal detector output.

**Uniform discrepancy.** Couple each microstep box to its midpoint by partitioning the ordinary length integral. The total shift changes by at most $3rh/(2s)$ with bin aperture $rh$. The ideal held function differs only across its jumps. For a particular jump, fix the second and third continuous offsets. In the first offset at most a length $3rh/s$ can contribute. Therefore the detector value differs by at most $3\,\mathrm{TV}(v)/s$, uniformly in position, where TV is the sum of absolute node jumps over the enlarged footprint. This bound uses deterministic lengths only. The intact mirror law has global TV at most $1/2$. A better exact finite implementation evaluates the weights by integrating the three-dimensional boxes cut by each jump plane (the truncated powers in `audit.py`). A finite midpoint sum by itself is still a staircase. Its derivative is no substitute for the differentiated detector.

For centered finite differences with offset $b$ of the midpoint output, the extra errors relative to differencing the exact detector are at most $3\mathrm{TV}/(sb)$ and $12\mathrm{TV}/(sb^2)$ in orders one and two, taking TV over the combined footprint. This follows from the absolute stencil sums. For the intact quadratic these differences have zero truncation error. Thus $b\to0$, $sb^2\to\infty$ suffice even with this entirely finite implementation. This limit order has to be paid for. At $M$ requested positions one direct pass needs $Ms^3$ hold reads and $M(s^3-1)$ additions before normalization (three positions for a central second difference). Duplicates can be reused only with storage. Files and weights must still be prepared.

**When is uniform dwell forced?** Generalize the pair test in Turok `Common_19_Weigh.obl`. Give $s$ microsteps positive calibration weights $p_i$, nonnegative dwell $a_i$ with positive total, and an undirected graph of testable exchanges. Require zero net change
$$
\sum_{i,j} p_i a_j d_{ij}=0
$$
for all antisymmetric tests supported on the graph. This holds iff $a_i/p_i$ is constant on each connected component. A test on a single edge isolates $p_i a_j-p_j a_i$, and paths propagate equality. Conversely pair the directed terms. A chain of $s-1$ tests suffices and is minimal among edge sets for global uniqueness. Removing a bridge allows independent scales. For equal calibration cells this forces the equal multiplicities in each pass. A complete product enumeration or conditional balance on **every** prefix of offsets is needed across passes. Equal marginals alone allow the same offset reused three times. In the continuum that gives one box three times as wide. A single commensurate box generically leaves a piecewise linear profile and loses the ordinary curvature between knots. The full balancing operation and the calibration cells are additional premises.

If normalized dwell on the product grid differs from uniform by total variation at most $\delta$ (half the sum of absolute normalized differences), the value error increases by at most $\delta\,\mathrm{osc}(v)$. Subtract the midpoint of the range before applying the triangle inequality. A sufficient condition with the same finite difference rule is $\delta=o(b^2)$ for bounded oscillation. No clock calibration follows from balance.

## Measure ledger

| Symbol | Domain and rule | What it measures |
|---|---|---|
| $B$ | Alternating binary pairing on the generated profiles | A comparison, with no sign or likelihood attached |
| $R$ | Positive F19 passage on an ordered pair | One native rewrite. A negative separation event uses two of these here |
| $K_m,d_m$ | Counting on separated mirror orbits, signed forward increment | Occupancy, then net entries. Total activity counts entries **plus** exits |
| $N=2K$ | Rank of crossing quotient, compatible signed stabilizer implementation | Independent binary generators. Bell entropy $N\ln2/2$ nats |
| $C_n,P_r$ | Count per $n^2$, then deterministic length averaging in index coordinates | Density and its distributed response, no law over histories |
| $V_s,L(g),J$ | Ring weights, amount generator, initial derivative contrast inside a radial cut | A distinct transport experiment on the same sites |
| $\rho,K_{\rm mod},D$ | Supplied normalized positive state, negative log on support, relative entropy | Modular information. The log on a kernel is excluded |
| $R_{\rm live},D_{\rm loss}$ | Rail radius and accumulated log attenuation | Control viability. Independent of area and heat |
| $\eta_A,A,T_{kk}$ | Entropy density, transverse area, stress contraction in a specified null frame | Added local field interpretation |

The spline averages count outputs. The entropy of a state averaged over cut choices is a different nonlinear observable. For instance two orthogonal pure states have zero mean entropy and their equal mixture has $\ln2$. Arithmetic averaging does not enact the mixture.

## Dimensional ledger

| Quantity | Units | Independent calibration |
|---|---|---|
| Bin $m$, index $x$, phase, radius, gain, log loss | dimensionless | Recorded position, comparison and cap convention |
| Transaction $C$, work $W$, time $t$ | attempts, J, s | Journal including refusals, energy meter and independent clock |
| $d_i,\gamma$ | log loss per transaction, per s | Controlled active and idle attenuation separately |
| $s,k_B s,\beta$ | nats, J/K, dimensionless inverse boost temperature | State, Boltzmann constant, generator normalization |
| $H,E_*,T$ | dimensionless, J, K | Fixed level gap and $k_BT=E_*/\beta$ for the thermal state |
| $A_*,L,\eta_A$ | m², m, nats/m² | Patch, null ruler and entropy density, none set by the comparison table |
| $\epsilon,\tau,J,P$ | J per normalized amount, s per generator unit, normalized rate in generator units, W | Transport amount conversion, timing and independently measured power |
| $T_{kk},f,f''/f$ | J/m³, dimensionless, m⁻² | Stress calibration, transverse area ratio, flat null length |
| $\hbar c,\hbar c^2$ | J m, W m² | Dimensional conversion in the slab moment and power residual |

**Finite illustration.** At $n=4$ the 20 sites include six active pairs and four diagonal orbits. Counts $0,3,4,3,0$ give signed changes $3,1,-1,-3$. The intact center has eight crossing generators, four Bell bits, normalized density $1/4$, cubic average $11/48$, cut curvature $-2$, unsmoothed cone rate $1/8$ at $g=1$ and flat rate $1/4$. A scan uses 18 positive passages. The optional adapter reserves $59+447(18)=8105$ attempts before unpriced extras. If $d=0$, $\gamma=1\,\mathrm{s}^{-1}$, the conservative gap is about 44.70 ms. With 447 equal consecutive operations and no other delays this permits about 100.005 μs per operation. These are illustrative constraints, not measured apparatus values.

**Costs of the actual replay.** The 4-bin fixture materializes six ordered pairs, six opening and twelve closing positive F19 substeps, thirty snapshots of two first-slot comparisons each, and a 3-bit ripple sum of six comparison columns (18 XOR and 12 `change` occurrences before simplification). It also prepares the two-item table, address schedule, two incidence columns per arm, two constants, three bit targets, side and two next-sign labels. The remaining native work is 19 judgments and their evidence, repeated twice per positive or broken program. The broken program omits one substep. The exact arena verifier separately constructs two dense matrices per host, uses rational matrix-vector products and enumerates cuts. Stabilizer restrictions use independent binary elimination. None of this measures physical time or yields a speed comparison. No performance benchmark was run.
