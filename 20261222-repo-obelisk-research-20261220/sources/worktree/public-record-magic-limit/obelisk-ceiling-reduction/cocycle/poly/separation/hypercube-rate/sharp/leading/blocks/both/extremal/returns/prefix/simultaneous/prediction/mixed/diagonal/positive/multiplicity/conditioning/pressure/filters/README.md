# Signed returns in positive polynomial filters

**The unrestricted $1/e$ ceiling remains open.** I obtained a universal obstruction to short positive filters, isolated the amount of cancellation they require, and resolved the next ten levels on the five-direction flat cube. The estimates do not construct an asymptotic advantage.

[Degree and cancellation proofs](Barrier.md) · [Optimal positive filters](Quadrature.md) · [Full-space certificates](Certificates.md) · [Interactive plots and operator projection](explore.html) · [Lean](Probe.lean)

![Positive filter loss, certified clusters and universal degree barrier](overview.png)

## What the estimates say about the constant

On a single odd cube component take $M=2^{r-1}$, $D=2^M$, $N=Mr$, $K=\sum_{i\sim j}\sigma_{ij} X_i Z_{B_j\setminus\{i\}}$, with $B_j$ the center star. The signs are arbitrary. Put $B=\|K\|/(M\sqrt r)$ and $H=K/\|K\|$. The [earlier reduction](../../../../../../../../../../README.md#setting) identifies $\max_\sigma B$ with the scaled uniform energy. The optimized law differs by $o(1)$ on that scale. The target is $\max_\sigma B^2\to1/e$.

For even $j$, write $U_j$ for the trace obtained by counting each row-and-column parity return positively, including the factor $D$. At the actual long power there is a [spanning-tree estimate](Barrier.md#5-at-the-actual-power-the-unsigned-side-is-asymptotically-exact)
$$
 1\le \frac{D U_{2Mr}}{4N^{2Mr}}\le \exp(2^re^{-2r}).
$$
The unsigned normalization is therefore known with vanishing relative error. With $Z=\operatorname{Tr}H^{2Mr}$, the signed fraction is determined by
$$
 \ln\frac{U_{2Mr}}{\operatorname{Tr}K^{2Mr}}=
 Mr\ln r-2Mr\ln B-M\ln2+\ln4-\ln Z+o(1).
$$
The term $Mr\ln r$ is universal. The next term of order $Mr$ carries the unknown constant. The weighted spectral count affects the smaller order-$M$ correction. This separates the two remaining mathematical tasks. Resolving pressure alone would still leave the [Bell eigenvector implication](../../../../Proof.md#3-a-necessary-condition-at-the-actual-power).

## What a successful positive filter must do

For $f\ge0$ on $[-1,1]$, $f(1)\ge1$, $\deg f\le2d$, every signing obeys
$$
 \ln\operatorname{Tr}f(H)\ge (M/2-2d)_+^2/M.
$$
The [proof](Barrier.md#2-a-lower-tail-estimate-for-every-complex-pure-state) uses a perfect matching split into two induced matchings and the Bell distribution of a top projector. It allows arbitrary complex entangled eigenvectors. A filter with subexponential trace consequently needs total degree at least $M/2-o(M)$. For $f(x)=\sum c_jx^j$, define $A_f=\sum|c_j|U_j/\|K\|^j$. Under the same small-trace condition
$$
 \liminf\frac{\ln(A_f/\operatorname{Tr} f(H))}{M\ln r}\ge\frac14.
$$
For filters of sup norm $\exp(O(M))$ on the interval, the same lower bound applies to the cancellation within the orders before the polynomial coefficients are combined. These are necessary costs. The sufficient degree for the [pressure comparison](Quadrature.md#2-the-test-for-all-bins-incurs-only-constant-log-error) is $O(M\sqrt r)$. The gap between those degrees on actual cubes remains open.

## The finite experiment

The [integer computation](returns5.txt) obtains the first 80 signed moments across 65,536 coordinates. A second [character calculation](sectors.txt) resolves the moments into 18 symmetry sectors and reconstructs the full integers. The [optimal real-line polynomial bounds](quadrature.txt) use exact orthogonal polynomials, root brackets and outward quadrature weights.

For the degree-30 optimal majorant at raw cutoff 27.055, the [absolute return weight](losses.txt) is about $2.42\cdot10^{14}$. Pauli order alone reduces this by a factor of 10,583,304. Combining coefficients reduces it by a further factor of 7,691,544 to 2.973592. The resulting count is at most two. The earlier quotient intervals supply both levels.

| Ordered ranks of $H$ | Certified open interval | Multiplicity |
|---|---:|---:|
| 6–10 | $(0.93185560,0.93186485)$ | 5 |
| 11–15 | $(0.92926835,0.92930532)$ | 5 |

Both clusters come from a 349-dimensional restriction repeated five times. All remaining nontrivial sectors have no eigenvalue at raw 25 or above. This sharpens the earlier sixth-level bracket $(.930,.937)$. The signing was chosen for its symmetry. Its global optimality is unknown. [Sector bounds](isolate_sector.txt)

## Verification

Run `bash finish.sh` here to verify the certificates using the saved exact moment arrays. Run `bash finish.sh full` to regenerate the arrays and replay the selected inherited checks. Python uses NumPy, SciPy, SymPy and mpmath. The interactive explorer uses no network services. The checks use the read-only Obelisk binaries, Node, macOS sips and single-file Lean 4.36.0. No Lake build ran.

[Canon search](canon.txt) · [Guarded signatures](signatures.txt) · [Fixture replay](fixtures.log) · [Native checks](engine_test.txt) · [Bell controls](bell_check.txt) · [Axioms](probe.txt) · [Audit](audit.txt) · [Visual tests](visual.txt)

The canon search matched an unrelated failure of spectral separation along a taper. The two exact witness scripts were replayed. I stopped the slow full prime scan and used exact root isolation and the eight recorded modular points in [the adapted replay](taper_intervals.py). Their recorded root counts and ranks agree. The four direct pressure checks reproduced their receipts using the parent's saved fixed-point traces. The new raw moments and sector moments were recomputed independently. I did not rerun every earlier study in the hierarchy. The new five-direction eigenspace conclusions also use the inherited quotient intervals and orbit representatives. The standalone Lean file verifies algebraic and finite-sum steps, with standard axioms only. It does not formalize the entire quantum, representation-theoretic or asymptotic arguments. The explorer was exercised in a mock DOM, and its static figure inspected.

## 1. What the record forced

An averaged left and right multiplication cancels every anticommuting extension of the current coefficient array. Surviving paths interfere again at equal endpoint masks. The resulting squared amplitudes equal the positive trace. Full low-order signed moments determine the best global step bounds by a forced-node quadrature rule. This uses positivity on the whole real line. The degree obstruction only needs positivity on the normalized interval.

## 2. What it did NOT force

In the three-direction menu, representatives 5 and 6 agree through degree five. The normalized traces of $(K^3-29K)^2$ are 1404 and 1788. This is an actual signing collision. It rules out universal recovery of that trace from lower orders even if every lower-degree positive filter may be queried. The finite computation gives no reason to impose flat symmetry on a general maximizing signing.

## 3. Exact minimum repair

For that pair the minimum additional polynomial degree is six when starting from scratch. With the fourth moment already available, one refinement bit suffices on all 32 representatives and is necessary. [Local](filter-native/resolve.out.json) and [core](filter-native/counts-replay.out.json) check the repair. Core's full-matrix rational computation exceeded its integer limit. I verified the trace instead by averaging eight disjoint two-coordinate compressions. Local checked the dense effects directly. At five directions the exact first global polynomial degree proving at most two levels above 27.055 by trace and integer rounding is 30. The optimum at degree 28 exceeds three.

## 4. Next foundational reduction

To settle the unrestricted constant directly, prove uniformly over maximizing signings that the log cancellation ratio at $2Mr$ exceeds $Mr(\ln r+1-o(1))$, or realize a fixed deficit from that rate. The spanning-tree calculation leaves no uncertainty of order $Mr$ in the unsigned count. One specific remaining question is how much of the signed squared norm survives each block of $M$ averaged extensions, conditional on the starting endpoint masks. The absolute return count forgets the relative phases of the amplitudes at those masks. For the pressure route, control the [positive quadrature weights](Quadrature.md#2-the-test-for-all-bins-incurs-only-constant-log-error) at the indicated near-top grid for one maximizing signing in each odd dimension.
