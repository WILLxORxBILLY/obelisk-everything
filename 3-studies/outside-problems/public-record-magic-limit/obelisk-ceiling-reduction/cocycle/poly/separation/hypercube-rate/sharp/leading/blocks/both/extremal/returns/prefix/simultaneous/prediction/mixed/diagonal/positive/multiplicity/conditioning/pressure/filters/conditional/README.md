# Conditional signed transfer through a full block

**The unrestricted $1/e$ bound remains open.** No family with a nonvanishing advantage was found. There is now a reduction that removes whole classes of interference terms from the actual matched block, a sharp order threshold for switching signs, and a full 16-step calculation in five directions.

[Written proofs](Proof.md) · [Arithmetic certificate](Certificate.md) · [Interactive visualizations](explore.html) · [Lean](Probe.lean) · [Axiom audit](audit.txt)

![Block gain, cumulative cancellation, contributions by difference and a phase collision](overview.png)

## The matched question

For odd $r$, one cube component has $M=2^{r-1}$ sites, $M$ centers and $Mr$ signed edges. With incidence $A$, let $K$ be the signed sum of $X_iZ^{A_j+e_i}$, $T=K/(M\sqrt r)$ and $B=\|T\|$. The [inherited reduction](../README.md) asks whether the maximizing $B^2$ tends to $1/e$. For $k=Mr$ take the incoming Pauli coefficients of $T^k$, then apply $X\mapsto(TX+XT)/2$ exactly $M$ times. The squared norm ratio is $G$. Its $M$-th root lies between $2^{-1/r}B^2$ and $B^2$.

Group the cross terms of this squared output by the two binary differences between their incoming endpoints. For maximizing signs, discarding every pair with **either** of the following properties changes $G$ by at most a relative $O(\exp(-0.003 M/r))$.

* Site and center differences together change at most $0.0038M$ bits.
* Either difference changes at most $0.18 M/(r\ln r)$ bits.

The cancellation inside each group matters. The proof reserves a short equal power on both sides of the incoming and outgoing spectral product. This reduces the dimension penalty from order $M/r$ in the logarithm to order $M/r^2$. The cutoff constants are sufficient choices. They are not optimized. The remaining sum still needs an upper bound.

## Measured cancellation

For the flat $r=5$ signing the prefix is $K^{80}$. All 16 extensions use the actual signed coefficients resulting from the preceding step. The following are outward enclosures rounded further from the [independent check](bootstrap.txt).

| Squared norm factor | Product over the block | Geometric mean |
|---|---:|---:|
| Unsigned contributions recomputed at each step | 0.0116736843 to 0.0116736886 | 0.75718237 to 0.75718240 |
| Fraction retained after interference | 0.0107295807 to 0.0107295847 | 0.75320192 to 0.75320195 |
| Matched signed gain | 0.000125253783 to 0.000125253786 | 0.5703112365 to 0.5703112370 |

In the equivalent matched left-multiplication expansion, differences changing both masks account for $0.89510018$ of the net gain. Combined weight 10 contributes $0.28543658$. Combined weights 22 and 24 contribute $-0.00022093$ and $-0.00004483$, each with absolute numerical error below $1.8\cdot10^{-8}$ including display rounding. [Full table](cross.txt) · [Cell data](cross.json)

## Verification scope

The [canon and closed queries](canon.txt), [signature checks](signatures.txt) and [fixture replay](replay.log) precede the new experiment. Native core finite checks replay the six sets of 64 prefixes with matching hashes. Local analyze and recovery check the flat collision and repair, and local quantum evaluates its six Pauli effects. [Native receipt](native_phase.txt) · [Requests and outputs](phase-native/) · [Exact matrices and signs calculation](phase.py)

Lean 4.36.0 checked 17 declarations plus two imported axiom checks, one file, one thread, warnings as errors and standard axioms only. No Lake builds or native decisions. [Transcript](probe.txt) · [Version](lean.txt). Lean checks the finite convexity, equality, counting, recovery, power reservation, Fourier triangle and persistence arguments. The Pauli identification, spectral diagonalization, completion, entropy and asymptotic estimates, and full numerical implementation are written or computational arguments outside Lean.

For reproduction, run **bash verify.sh full** in this directory to regenerate the large arrays. Omitting the last argument reuses the saved five-direction data. The scripts read earlier code and certificates, the frozen Obelisk tools and the existing Lean cache. They use Python with NumPy, SciPy and SymPy, Node for a mocked canvas and control check, and macOS sips for the PNG. The HTML is self-contained for viewing. The Hilbert projection uses Pauli index $16a+c$ for $X^aZ^c$. The plotted axes are a selection of three coordinates, with no claim of an isometric embedding of the entire operator.

## What the record forced

For the same signing throughout, only differences large enough on both sides need to be controlled at leading order. If the signing can change between prefix and continuation, the matched choice maximizes the entire gain for its gauge orbit. Changing $o(M)$ row and column signs has vanishing cost in the scaled root. For maximizing signs a loss of 0.004 requires and can be achieved with order $M$ switches for sufficiently large odd $r$. [Proof §§2–5](Proof.md)

## What it did NOT force

At $r=3$, flat prefix gauges 0 and 29 have the same absolute coefficients, the same spectrum and the same length. With continuation 0 their scaled fourth-root gains are 0.99471096 and 0.02933321. Matching both gives the same peak. The switched experiment, the supplied record and the gauge menu are choices. This collision cannot imply a better matched signing. Neither the five-direction number nor its negative left-transfer terms settle the asymptotic Jordan problem.

## Exact minimum repair

Given the signing orbit and all incoming magnitudes and spectral data, the target is the **entire response as a function of continuation gauge**. For every signing and odd $r\ge5$, exactly $2M-2$ binary answers suffice and are necessary. Independent signs of nonzero incoming Pauli coefficients attain this cost. At $r=3$ the six tested representatives 0, 1, 5, 6, 10 and 29 require 6, 6, 5, 6, 6 and 3 bits respectively. These are exact record sizes, with no bound on physical sampling cost. For vanishing sup error on peak-normalized rooted profiles, maximizing signs still require at least $(0.02839/\ln2-o(1))M$ bits.

## Next foundational reduction

On the retained differences $d$, let $p_d$ and $q_d$ be the normalized-trace Pauli coefficients of $T^{2Mr}$ and $T^{2M}$. Bound the signed sum $\sum_d p_d q_d/p_0$ by $(1/e+o(1))^M$ or produce a maximizing subsequence exceeding that base by a fixed amount. The two arrays are powers of the same signed matrix. The first unresolved estimate is their alignment on differences changing many sites and centers simultaneously. Independent gauge averaging removes precisely that alignment.
