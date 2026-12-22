# How long must a signed Pauli return retain its signs?

**The unrestricted squared constant remains open.** This study gives a sharp threshold for a class of block estimates of the residual return, a uniform improvement of the amplitude bound and an exponentially accurate reduction of the signed sum to a restricted class of multiplicities. It does not produce an asymptotic advantage.

[Interactive explorer](explore.html) · [Vector figure](overview.svg) · [Positive walk and threshold](Rate.md) · [Signed estimates](Pruning.md) · [Lean source](Probe.lean) · [Audit](audit.txt)

![Signed return rates and phase collision](overview.png)

## Normalization and conclusions

On one odd hypercube let $M=2^{r-1}$, $N=Mr$ and $q=2N$. Choose $q$ independent uniform incidence letters, with replacement. Each edge has one fixed supplied sign. Use normalized trace and write $H=N^{-1}\\sum_e\\sigma_e P_e$, $T=\\sqrt r H$, $B_\\sigma=\\|T\\|$, $S_q=\\tau H^q$. The signed probability is the difference between the probabilities of returns to $+I$ and $-I$. It is nonnegative at even $q$. The dimension penalty is small on this scale,
$$
 2^{-1/(2r)} B_\\sigma \\le \\sqrt r\\, S_q^{1/q} \\le B_\\sigma .
$$
The target is $\\limsup_r\\max_\\sigma B_\\sigma^2\\le 1/e$. The product lower bound is $(1-1/r)^{r-1}\\to1/e$. A finite value above $1/e$ cannot by itself demonstrate a nonvanishing advantage.

**Isolated swaps.** On any one initial segment of length $o(N/\\ln N)$ the unsigned surviving return has $q$th root tending to 1. Repeating a single letter on that interval costs only $\\exp[-o(q)]$ and avoids all isolated conflicts. The exponent of the signed total must therefore be recovered almost entirely from the residual signs.

**Regrouping.** Anticommuting a new letter against the entire prefix cancels every conflict with the accumulated product. This is an exact regrouping via $J(X)=(HX+XH)/2$ of the same signed polynomial. It need not retain a subset of the previous survivors. Sum signs within blocks of $k$ steps, take entrywise absolute values in the Pauli basis at the boundaries, and use a symmetric split of the return with remainder first on each half. Denote the resulting probability bound by $L_k$. [Rate.md](Rate.md) proves, uniformly over signings,

| Block regime | Consequence at $q=2Mr$ |
|---|---|
| $k=o(M/r)$ | $L_k^{1/q}\\to1/2$ |
| Arbitrary $1\\le k\\le Mr$ | $L_k^{1/q}\\to0$ exactly when $kr/M\\to\\infty$ |
| $k=o(M/\\sqrt r)$ | $\\sqrt r\\, L_k^{1/q}\\to\\infty$ |
| $k=\\Omega(M)$ | $\\sqrt r\\,L_k^{1/q}=O(1)$ |
| $k/M\\to\\infty$ | $(L_k/S_q)^{1/q}\\to1$ |

The lower estimate is at the identity. It uses explicit paths through $4^M\\exp[-o(M)]$ reachable labels, with many admissible orders and a reversible comparison after access. The upper estimate couples a row of the signed power to the actual trace moment before counting its allowed endpoints. In particular
$$
 \\frac1q\\ln(S_q/L_1)=-\\tfrac12\\ln r+\\ln(2B_\\sigma)+o(1).
$$
This determines the size of the cancellation required after prefix filtering up to the unknown spectral constant.

**Signed contributions.** [Pruning.md](Pruning.md) proves $\\sum_e|\\langle P_e\\rangle|^2\\le eM$ for every common state by an edge-weighted rotation. Together with the [signed adjacency test](../../Proof.md) this improves $B_\\sigma<1.64847$ to $B_\\sigma<1.647639$, hence $B_\\sigma^2<2.714714274321$. More importantly, write $c_n$ for the combined signed coefficient of every order with edge counts $n$. Relative to $G_0=(er)^{-q/2}$, the total absolute coefficient mass of classes with support $\\le N/12$ or empirical relative entropy $\\ge4$ nats from uniform is at most
$$
 (N e^{-0.0124q}+e^{-0.045q})G_0.
$$
This permits deleting **whole classes** even at the conjectured exponential scale. It does not permit selecting individual orders after seeing their phases.

## Replication and scope

Run `bash verify.sh` here for the new checks, or `bash verify.sh full` to include the inherited local checks and canon queries. The scripts use the existing local tools, Python with NumPy, Node, macOS sips and the existing Lean 4.36.0 dependencies. They use single-file Lean with one job, warnings as errors and a local output. No build is required.

* [Canon queries](canon.txt), [inherited replay](replay.log), [native collision](residual-native/recovery.out.json), [reference measurement](residual-native/control.out.json), [Lean axiom declarations](probe.txt) and [verification](verification.txt).
* [Exact integer comparison](exact.py) checks all 32 supplied three-direction signing representatives against direct matrix powers through 24 letters. The 70 reachable labels lie inside the full 256-label space. [Raw counts](exact.json) omit the uniform denominator $12^{24}$. [Terminal diagnostics](exact.txt) print rates scaled by $\\sqrt3$. The figure's first two panels use **unscaled** rates. The lines join only computed divisors and assert no monotonicity under arbitrary changes of block size.
* [Multiplicity enumeration](cycles.txt) counts 2,010 returning multiplicity classes with at least one admissible order at length eight. All 1,776 bipartite classes are coherent. Of 234 others, 186 contain both signs. [Route checks](route.txt) include an explicit 113,664-step padded path at $r=19$. These examples test the arguments. The limits use the written proofs.
* [Visual tests](visual.txt) exercise the interactive calculations against the data using a simulated DOM. The four panels have a static fallback. The scale panel gives analytic comparison functions, with no extrapolation from small cubes.
* Lean checks 37 finite statements, including the Jordan recurrence, phase obstruction, commuting partition result, controller arithmetic, variance and transfer inequalities, threshold implication, harmonic budget and final scalar estimate. The cube routing construction, spectral and measure arguments, full asymptotic estimates and analytic coefficient extraction are written proofs. The [source](Probe.lean) exposes the hypotheses passed to each finite implication.

## 1. What the record forced

A commuting-prefix test leaves a positive walk with per-letter rate $1/2$. Even exact summation within every block of length $o(M/\\sqrt r)$ cannot control the scaled rate if each boundary then discards all signs. At the same time genuine signed contributions outside the retained multiplicity classes are negligible in aggregate.

## 2. What it did NOT force

In [the supplied edge order](exact.json), $2,0,7,3,3,7,0,2$ gives $+I$ and $3,0,7,2,3,7,0,2$ gives $-I$. Appending sixteen copies of edge 0 preserves the collision at $q=24$. Both pass the initial four-letter swap test and every prefix test. Counts, final Pauli masks and acceptance do not determine the phase. An odd cycle is necessary for such disagreement by the two-color monoid theorem. It is insufficient by the length-six examples. The block convention, choice of segment and coherent control are supplied choices.

## 3. Exact minimum repair

For this two-row recovery problem the minimum is one bit. Record the crossing sign relative to a reference order. Direct matrix products compute that bit. The native quantum test uses the resulting controlled reference states $|+\\rangle,|-\\rangle$ and gives probabilities 1 and 0 for the plus effect. A global sign on an isolated density matrix is unobservable. This test supplies a coherent reference and makes no storage lower-bound claim for the general optimization.

## 4. Next foundational reduction

It suffices and is necessary to bound $\\max_\\sigma |\\sum_{n\\in\\mathcal D}c_n\\sigma^n|\\le G_0\\exp(o(q))$ for the retained classes of [Pruning §4](Pruning.md). Their anticommutation graphs require more than $r/24$ colors. Even any half of such a word requires at least $r e^{-8}/8$ colors. The missing estimate is simultaneous cancellation across these dense supports, including the dependence of their phases on a single common signing. The block obstruction rules out recovering that estimate solely from short positive transfers.
