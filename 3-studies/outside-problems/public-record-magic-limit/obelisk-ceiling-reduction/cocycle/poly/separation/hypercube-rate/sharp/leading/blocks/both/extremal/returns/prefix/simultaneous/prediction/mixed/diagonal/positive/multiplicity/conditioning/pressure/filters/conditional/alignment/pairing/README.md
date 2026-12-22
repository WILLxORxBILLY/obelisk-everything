# Two cancellation scales in the signed Pauli cube

[Interactive viewer](explore.html) · [Conditional sign law](Crossover.md) · [Per-letter threshold](Threshold.md) · [Product approximation](Proof.md) · [Lean](Probe.lean) · [Audit](audit.txt)

**The sign of a typical return becomes unpredictable much earlier than cancellation changes its exponential rate by a vanishing factor per letter.** The two lengths are $\sqrt{M/r}$ and $M/r$. A third obstruction at $M/\sqrt r$ comes from the sheer number of identity returns. The exact unrestricted single-edge $1/e$ question remains open.

![Conditional mean sign, per-letter return ratio, exact and bounded finite traces and the fourth-order repair](overview.png)

## The two thresholds

Use the [same odd component and edge operators](../Proof.md), $M=2^{r-1}$ sites, $M$ centers, $N=Mr$ incidences. Draw a positive even number $q$ of edges independently and uniformly. A return has even multiplicity at every vertex. Its operator product is $+I$ or $-I$, including all prescribed signs. For $H=N^{-1}\sum_e O_e$ write $S_q=2^{-M}\operatorname{Tr} H^q$ and let $U_q$ be the probability of return. The conditional mean sign is $S_q/U_q$. For every sequence of signings as odd $r\to\infty$,

$$
 \boxed{S_q/U_q=\exp(-q^2r/(6M))+o(1)},\qquad
 \boxed{(S_q/U_q)^{1/q}\to0\iff qr/M\to\infty}.
$$

The first estimate is additive. No claim about its relative accuracy at small mean sign is implied. For instance, along even lengths nearest $(M/r)^{3/4}$ the mean sign vanishes while its $q$th root stays bounded away from zero. The two quantities encode different questions.

The mechanism starts with a random order of two anticommuting letters each occurring twice. Four of six orders contribute plus and two contribute minus. Each isolated such pair contributes $1/3$ on average. At $q\sim a\sqrt{M/r}$ their count tends to Poisson with mean $a^2/4$. At longer lengths the pairs cease to be isolated globally. The proof finds an isolated swap **inside a short segment**, even conditional on the whole word returning. This uses a doubleton counting identity relating the occupancy moments of the return law to inverse moments of the classical parity test. At still longer lengths a signed spectral entropy estimate and an unsigned determinant comparison take over.

A further consequence in the window $q/(M/r)\to\infty$, $q/M\to0$ is
$$
 U_q^{1/q}\sim q/(eM).
$$
This gives a sharp obstruction for the **minimum** absolute word mean over states, which equals $U_q$. At $q\sim cM/\sqrt r$ its root divided by the optimal single-letter mean is $c/(eB_r)+o(1)$, where $B_r=\sqrt r b$ is the maximum scaled amplitude. Thus for $c>4.482$ even the smallest absolute mean beats the independent product scale exponentially. This applies to the balanced power too. It is a long-word obstruction, not an improved single-edge strategy.

## Why the four-edge attack changed direction

Let $b=\max_s\mathbb E_e|\operatorname{Tr}sO_e|$. The [product theorem](Proof.md) gives one ensemble of physical conditional states that approximates every ordered word correlation in mean absolute error $o(b^j)$ simultaneously for $j\le q$ if $q^4r^2\ln r=o(M)$. For the maximum absolute mean the weaker rooted equivalence holds if $q^2r^2\ln r=o(M)$. Both allow exponentially many letters in $r$. The proof replaces the absolute variance penalty by a shifted entropy at the scale of the tail being tested. It handles noncommuting tails separately.

In particular, the three fourth-order pairings have the **same** conditional product approximation in this average. This conclusion is stronger than a separate fit for each pairing. Adversarial tuples with repeated or conflicting edges can still differ. A proposed separating test built only from bounded weights on the uniform fourth-order average must survive the product approximation. The conditional vectors already come from the physical menu, so this alone cannot bound their maximal one-edge mean. Restricting the menu to rare overlaps changes the question.

## What was checked

* [Native replay](replay.log) reruns inherited tests including the earlier four-bit-profile precursor, sign collisions and scalar certificates. [Canon and closed queries](canon.txt) and [guarded signatures](signatures.txt) identify the inputs. The [four-edge program](four.py) uses the installed core finite engine with replayed SHA-256 results and local recovery, analyze and quantum effects. [Results](four.txt) and [native requests and responses](four-native/).
* [Return calculation](returns.py) and [results](returns.txt) give every even length 2 through 96. For unsigned counts, sum the incidence bilinear form to each power over both sign lists. For a fixed first list group the absolute column fields, then convolve the independent second-list signs with integer counts. The three-direction signed traces use arbitrary-precision matrix powers on all 32 switching representatives. The arbitrarily signed large-dimension theorems do not assume that the flat signing is optimal.
* At five directions use the flat signing and all 65,536 physical dimensions. With $K=NH$, $q=2m$, compute the Frobenius square of $(K/27)^m$ by full columns weighted by symmetry-orbit sizes. Divide by the dimension and multiply by $27^{2m}$ to get the signed count. The [inherited rounding argument](../../Certificate.md) with the [replayed norm cap](bootstrap.txt) bounds the Frobenius error by $e=mD(1.014)^m/2^{53}$, $D=65536$. For approximate norm $z$ the squared norm error is at most $e(2z+e)$. Integer limb sums give the approximate square exactly. The largest relative error radius against a computed signed count was below $5.27\cdot10^{-10}$. The five-direction value at 96 is approximately $S_{96}/U_{96}=5.66752\cdot10^{-41}$, with per-letter factor $0.38085925$.
* The [kernel log](probe.txt) and [audit](audit.txt) cover 36 declarations and two imported checks. These include the logarithmic gain with opposite outcome tilts, telescoping, absorption, normalized threshold implication under moment hypotheses, noncommutative swap through an arbitrary intervening list, cancellation by an involution and recovery. The spectral, counting, limit and physical measurement arguments are written proofs. The two full asymptotic laws are not end-to-end Lean theorems.
* [Plot checks](visual.txt) exercise the self-contained viewer with a mock DOM. The overview was rendered and inspected as a PNG. The finite band uses [the explicit bound](Crossover.md#4-a-finite-error-envelope-for-the-first-transition), without simulation or fitted parameters. Numerical plotting uses floating-point display precision. The curves in panel 02 are scale functions only. All plotted empirical traces use positive even lengths.
* Run `bash verify.sh` from this folder in the existing environment. It uses the installed Obelisk binaries, NumPy, SciPy, Node, sips, the existing read-only dependencies and single-file Lean 4.36.0 with one worker and warnings as errors. No Lake commands are needed.

## 1. What the record forced

For a product of edge operators, the binary endpoint and the reordering phase determine its action. For the orderings $abcd,acbd,adbc$, their signs relative to the first are $1$, $(-1)^{[b,c]}$, $(-1)^{[d,b]+[d,c]}$, with brackets the anticommutation bit. Reordering supplies no new scalar state expectation once the phase and the first value are kept. At three directions the four relative-sign patterns $(+++),(++-),(+-+),(+--)$ have counts 8064, 5760, 3456 and 3456 out of 20,736 ordered tuples. This exact statement and the probability laws above concern different records.

## 2. What it did NOT force

Suppose instead that the record consists of **all** expectations of words of lengths zero through three, the signing and incidence matrix. The target is the full ordered fourth-word expectation table. A new phase-corrected Pauli $R$ at length four gives states $(I\pm R)/D$ with identical records by Pauli orthogonality and opposite fourth answers. In three directions the diagonal matching gives $R=X^{1111}$. These are actual density matrices with spectra 0 and $2/D$. The tests check the two effects for each of the 15 new labels. This collision persists even when the record contains all shorter moments without noise.

## 3. Exact minimum repair

Allow any scalar linear expectation per reading and all density matrices. A Pauli word can be phase-corrected to Hermitian form. Let $L_k$ be the set of binary endpoint labels reached at exactly length $k$. The minimum number of extra scalar readings is
$$
 |L_4\setminus\bigcup_{j<4}L_j|.
$$
Measure each new Hermitian coordinate once as an exact expectation and restore the known phase. For necessity, perturb $I/D$ within the real linear span of the new Hermitian Paulis. Any smaller collection of readings has a nonzero kernel there. Scale a kernel vector to keep both perturbed states positive. Even adaptive exact readings cannot avoid this lower bound on the branch of the unperturbed state.

| Odd dimension | Labels at length four | New independent real coordinates |
|---|---:|---:|
| 3 | 64 | **15** |
| 5 | 903,261 | **900,340** |

At three directions the exact minimum of commuting Pauli measurement settings is **two** for these observations. In decimal $(X,Z)$ masks the first setting uses $(0,15)$ and $(x,15-x)$ for all six weight-two masks $x$. The second uses $(15,z)$ for the eight even masks $z$. Each group commutes internally. For example $(3,12)$ and $(15,5)$ anticommute, so no common projective basis can recover both from arbitrary states. The native finite test checks the two probe groups separately. The linear rank argument establishes joint minimality. Exact expectation cost and number of settings do not count sample shots.

More generally the minimum for fourth words is $(1-o(1))\binom{Mr}{4}$. Almost every four-set of edges is an induced matching by a union bound on the two cross incidences. Each gives a unique new label with four site bits and four center bits. Conversely, only the subset of letters of odd multiplicity matters. A repeated letter reduces to a shorter word up to phase. This proves the matching upper bound.

## 4. Next foundational reduction

At the actual long power $q=2Mr$ the per-letter ratio is already asymptotic to $B_r/\sqrt r$ by the normalized spectral moment squeeze and $U_q^{1/q}\to1$. The sign theorem explains why the unsigned average loses the information required to see $B_r$. The unresolved target is $\limsup B_r^2\le 1/e$, or a physical family with a persistent excess. A more discriminating record is the **signed residual after pairing off the isolated swaps**. Its supporting words have no isolated anticommuting pair in the chosen segment. Every other multiset cancels exactly. The next quantitative question is whether the signed contribution on those surviving multisets has $q$th root at most $(e^{-1/2}+o(1))/\sqrt r$ at $q=2Mr$. A mere estimate that their total probability vanishes will not suffice.
