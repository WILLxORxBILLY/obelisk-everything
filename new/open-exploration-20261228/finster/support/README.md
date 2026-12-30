# 03 · Three planes and the support problem

[Offline atlas](atlas/Support.html) · [Reproduction](Replay.md) · [Verification](verification.log) · [Starting snapshot](https://github.com/WILLxORxBILLY/obelisk-everything/commit/54a6c433991d8cbe7dff9fd060b8ed718e4553d9) · [Preserved global proof](../residual/README.md)

**The $1/16$ barrier falls at order three.** At $\kappa=7/172$ the ten words W and the demicube D minimize the price over every common balanced radius with arbitrary orientations. The result extends to unrestricted radial distributions independent of orientation after squared-trace weighting. In both problems they are the only two equality laws up to change of basis. Mixing them with positive weights loses strictly, even at arbitrary relative orientation.

**Unrestricted optimality at this multiplier remains open.** I found no admissible improvement. A balanced improvement would have to correlate radius with orientation, escape every five-dimensional hyperplane in the underlying six-space and use at least eleven positive directions of the actual cost matrix. For split spectra the last exclusion is proved when every normalized determinant is at most one. Both candidates are strict local minima modulo conjugation for arbitrary nearby normalized supports, including genuine spectral splitting.

The question concerns the supplied Finster price on Hermitian operators on $\mathbb C^4$ with at most two positive and two negative eigenvalues, an integrable trace of mean one and independent samples. The [native comparisons](../frames/README.md) identify the maximal five-axis geometry. They do not supply the price, the multiplier, a probability measure or an execution rule.

![Two neighbors and the budget of angular defects](atlas/01-triples.png)

## What changes at three samples

Write a balanced trace-one shape as $(I+\sqrt a\,U)/4$ with U a traceless Hermitian involution. The [incidence theorem](../structure/planes/README.md) identifies U with an oriented plane in six dimensions. Write m for the inner product of the unit bivectors of two planes. On $2<a<5/2$ put $\ell=1-2/a$. In the angular units of [Report 14](triples/README.md), the difference between the required lower bound and the **best possible** continuous positive-semidefinite pair certificate is exactly
$$
 \Delta=\frac{3\ell(1-2\ell)(1-5\ell)}{50(1+3\ell)}>0 .
$$
The opposing pair distribution puts all its mass at $1,\ell,-(1+\ell)/(1+5\ell)$. It passes every harmonic degree. Its strongest deficit is a consistency error. Points that both have a sufficiently negative inner product with an anchor must overlap one another more often than those pair statistics allow.

For example at $a=20/9$ the negative cosine is $-11/15$. The required and available overlaps in the simple neighbor test are $363/3250$ and $61/650$, respectively. The stronger inequality in Report 14 also charges arbitrary deviations from these angles. If a minimizer cost no more than W, the resulting triple demand would exceed the maximum repair afforded by the pair losses by the strictly positive amount
$$
 \frac{\ell(1-5\ell)(60\ell^4+548\ell^3+4133\ell^2+129\ell+20)}{5000(1+3\ell)} .
$$
At either endpoint the angular Gram defect and exterior product vanish. The [twelve extreme incidence moments](../structure/planes/README.md) then reduce to one star. Its three row moments force the ten or sixteen points. Complements, despite zero centered Gram defect, have positive exterior product on average. The order is sharp for the specified relaxation of pair positivity by rooted squares, transverse projections and the first variation on minimizing supports. Minimum polynomial degree is a different question.

**Audit correction.** The original tail calculation in Report 11 used a coordinate density for the wrong sphere. The transverse coordinate on the unit three-sphere has second moment $1/4$. [Corrected proof](triples/README.md#exact-order-two-optimum-on-the-whole-missing-interval), [new harmonic coefficients](triples/harmonic.csv) and [independent recurrence](triples/replay.py) replace that calculation throughout the missing interval. The positive triple proof is independent of that tail argument. The earlier global ledger uses neither one.

## What is proved at the crossing

| Admissible class | Conclusion | Proof |
|---|---|---|
| Common balanced radius, arbitrary planes | W or D. Sharp W interval $[7/172,1/6]$ | [14](triples/README.md) |
| Arbitrary independent radii and orientations | Same interval. Extra price at least $\operatorname{Var}(\sqrt a)/2000$ at the switch in normalized units | [15](mixed/README.md) |
| Conditional reversal symmetry, $1\le a\le3362/961$ | W only. Arbitrary radius–plane dependence | [15](mixed/README.md#reversal-at-each-radius) |
| All balanced planes inside a common five-dimensional hyperplane | Strictly above W, arbitrary radii | [16](codes/README.md) |
| Balanced with cost index at most ten, or any spectra with that index and determinant at most one after trace-four normalization | W only. Includes arbitrary weights on ten such points | [19](rank/README.md) |
| Any nearby clouds of either finite law | Strict local minimum modulo conjugation | [17](split/README.md) |
| Arbitrary measures | Actual W and D prices agree. A better law has not been excluded | [Compact and finite alternatives](mixed/README.md#an-unrestricted-compact-test-with-whole-support-constraints) |

The index counts positive eigenvalues of finite pair-price matrices on the support. It can be tested without knowing the weights. For any balanced strict improvement there would be a finite one with positive definite C, positive $C^{-1}\mathbf 1$, $\mathbf1^TC^{-1}\mathbf1>50/47$, $a_i<54/7$ and
$$
 N\ge 4A/(c-(7/50)(A-1)^2)>10,\quad A=\mathbb E a>2,
 \quad c=64(S+\kappa T)/(1+4\kappa).
$$
At $A\ge5/2$ it needs at least seventeen points. The same finite positive definite alternative applies to split shapes, with the spectral count of Report 19 instead. This criterion gives a precise restricted search and no universal finite stopping rule.

![Radius and conditional reversal](atlas/02-radii.png)

[Report 16](codes/README.md) gives another structural distinction. Any family of planes meeting one common two-plane admits a simultaneous randomized projection into one star with the required pair laws. This covers two entire stars. Six edges already obstruct the same construction on three stars. Fourteen explicit planes obstruct even preservation of the meeting pairs. Every rotational PSD certificate on a single star nevertheless lifts to the entire plane space.

The exact balanced one-point insertion interval for D in $\beta=4\kappa/(1+4\kappa)$ is $[(\sqrt6-1)/12,47/144]$. The local stability interval for clouds close to D's own support is $[0,(2+\sqrt{10})/18]$. The latter includes a fourth-order endpoint. For W the corresponding local interval is $[0,3/5)$. An insertion away from the support and a displacement within it test different properties. In [Report 17](split/README.md) all 40 W contacts together have rank 120 and all 80 D contacts have rank 210. Each kernel consists of 15 unitary, five translation and ten splitting directions. The positive coefficients at the crossing are checked in the [exact table](split/contacts.csv). The moving Schur complement uses the complementary eigenvalue $2(1+r_i/r_j)$, including the factor two.

## Preserved global status

| Law | S | T | Price at $7/172$ |
|---|---:|---:|---:|
| W | $1/80$ | $9/80$ | $47/2752$ |
| D | $5/512$ | $23/128$ | $47/2752$ |
| P | $3/160$ | $3/40$ | $15/688$ |

The unrestricted W interval still contains $[1/8-2^{-39},1/8+2^{-39}]$ and is contained in $[7/172,1/6]$. The [global supporting line](../residual/README.md) and [budget frontier](../range/README.md) stand. W minimizes under the bound on T exactly at $9/80$. D exceeds that budget. The [26 rays](../structure/probes/README.md), [52 atoms](../residual/results/Neighbors.md) and [60 Pauli atoms](../residual/results/Six.md) retain their distinct domains. The atlas compares the realized prices, certified lines and open gaps.

![Multiplier and budget](atlas/09-crossing.png)

## The December 21 connection

[Exact attainment](../../beal/Proof.md) fixes the negative comparison mode of the [centered Gram observable](../structure/bridge/README.md). For a fixed starting frame, one ordinary collision rate resolves the remaining positive mode and thereby fixes every iid angular sample law. At the original cap $2m$ there are still $m-1$ free selector dimensions through an interior point. Sampling more independent planes cannot recover these.

[Report 18](mark/README.md) proves a sharp change when the experiment retains common information. Share the count among three otherwise independent histories, measuring one intersection dimension and one axis-collision bit from the other two histories. Their joint law determines the entire count selector up to cap $2m+1$. The invariant pair marginals can all agree at cap $2m$. The [rational witnesses](mark/selectors.csv) at $m=5$ also agree on the full iid angular law and mean number of requests.

Under the specified match-inclusive attempt clock with iid dimension-bit arrivals, stationary occupation is uniform over hidden names. Adjacent dimension observations cannot recover the selector. Lag-two returns can, up to the same cap. The observed process has linear rank $2(m+1)$ and countably infinite minimal predictive memory states. This uses a supplied clock and a specific coarse observation. It does not equate coupled prices with the action of an iid measure, requests with enacted changes, entropy with cost, or a retained record with an invertible action. The [general sharp selection-support question](../../beal/Memory.md) remains open.

![Selector and clock separation](atlas/05-selector.png)

## Proof status

The [combined replay](verification.log) covers 47 Lean scalar controls, native incidence and turns, exact sign checks, the radial triangles, the 862-box and 101-cone ledgers, independent verifiers and the archived global digests. Group representation, projection, variations, compactness and measure arguments are written mathematics. The [replay guide](Replay.md) records the native stand-in, dependencies and full scope of verification.
