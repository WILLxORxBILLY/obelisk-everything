# 05 · Can a compiler always stay within one extra live bit?

**Obelisk · December 21 Blueprint · Binary reversible controllers**

[Interactive atlas](visual/index.html) · [Replay guide](REPLAY.md) · [Proof index](README.md) · [Verification log](evidence/verification.log)

**No, unless P = NP.** Even a guarantee of any fixed number of extra bits would suffice to decide 3-SAT in polynomial time. Under deterministic 3-SAT ETH, the right worst-case additive order is logarithmic in the number of explicit labels. There is still a polynomial-time approximation scheme for *relative* error in bits.

These answers assume the [04](../blueprint-binary/REPORT-04.md) contract. Every sharp label can start. The supplied binary letter determines a partial action, every copy must serve every legal call, and undo knows that letter and takes one saved digit of radix two. Required responses, availability, execution and reversal remain exact. No added selector, hidden command, clock or primitive participates.

## 1. Where the obstruction comes from

One extra bit doubles the available code space. An exact-threshold proof that separates adjacent totals can therefore miss the question. [05A](GAP.md) constructs a **gap across powers of two**. For any fixed allowance $C$ the true optimum can be forced to satisfy
$$\text{yes: }b^*\le u,\qquad \text{no: }b^*\ge u+C+1.$$
At $C=1$ an executable output of width at most $u+1$ versus at least $u+2$ distinguishes the cases. Every instance has optimal receipt radix two. The cost lies in allocating positive whole copies.

The reduction stores small local counts as rounding remainders of a common hub value. One directed check of a projection equation can miss cheaply in one direction. A second check with opposite signs makes **every nonzero discrepancy cost an entire modulus**. All physical wire weights are positive. A low-cost solution forces genuine nonnegative integer tables of small total. If a bit can take both values, keep its less frequent positive value. Each such pin at least halves the total. When the entries stop splitting there is a deterministic assignment, and three remaining levels suffice to test all clauses. At one extra bit the proof uses total at most four and depth at most five.

Using actual variable subsets controls the size when the allowed gap grows. For $C=\lfloor\alpha n\rfloor$ with $n$ formula variables and small fixed $\alpha$, the table count is bounded by $2^{(h_2(\alpha)+\alpha)n+o(n)}$. The physical graph grows only polynomially in the table description and $2^C$. An $o(\log m)$-bit guarantee on $m$ labels would yield arbitrarily small exponential constants for 3-SAT. The ETH claim fixes the order, leaving the best positive coefficient open.

## 2. Structural boundaries

| Binary controller at radix two | Established result |
|---|---|
| Incoming fibre size at most two | All ones is exactly optimal |
| State graph a forest | Exact polynomial construction or rejection |
| Transient strongly connected components of internal degree at most two | Exact polynomial, even with large tight sinks |
| State width two, incidence width three and fibre size three simultaneously | Exact copy and packed-width threshold decisions are NP-complete |
| Both widths at most three, fibre size three and primal width at most eleven | All fixed additive bit allowances are NP-hard |
| Incidence width one | Topological integer solution after accounting for loops |
| Incidence width two alone | Unresolved here |

See [05B](WIDTH.md). State width concerns undirected adjacency. Incidence width keeps a separate vertex for each inequality. Width of a factorization of the *population* is a third issue.

## 3. What to compile in practice

The [Rust compiler](src/lib.rs) first extracts the primitive balance rays of saturated sinks. It computes a real lower envelope on the remaining labels. If taking ceilings already works, the result is exact. Otherwise it tries flooring and adds one unit of numerator pressure in the doubled inequality **only where flooring actually fails**. Marked rows can never fail again. A loop delay never needs marking. The executable upper vector costs no more than the default 04 allocation, potentially with more LP calls.

With $t$ transient labels and $h$ distinct targets marked, the lower and upper vectors satisfy
$$ L\le c^*\le U\le\left(1+\sum_{j=1}^t\min(j,h)\right)L.$$
A directly verified one-bit certificate is $\sum U\le2^{1+\lceil\log_2\sum L\rceil}$. [05C](GUARDS.md) proves this and a second, conditional test based on the slack pattern. The solver reports the actual certified gap if the one-bit test fails. The relative bit scheme remains available via `precision`. Polynomial bit bounds assume a polynomial-time rational LP implementation. The included exact Bland tableau has no polynomial pivot guarantee.

| Explicit labels | Old live bits | New live bits | Exact optimum | New codes |
|---:|---:|---:|---:|---:|
| 28 | 17 | 13 | 12 | 5,462 |
| 36 | 18 | 14 | 14 | 13,654 |
| 60 | 21 | 16 | 15 | 38,230 |
| 92 | 22 | 17 | 16 | 70,998 |

The [family](examples/scaling.rs) has an analytic optimum. Uniform safety slack can amplify its copy count by an unbounded factor. The new allocation is within one bit for the entire family. In the last row the exact count is 53,248, compared with 3,157,276 under the old policy. The same machine still saves one digit at each unreversed step. These are experiments and a class theorem, with no universal one-bit promise.

Construction stores polynomial-bit LP evidence. For $e$ legal edges and $B$-bit endpoints the interval tables take $O((m+e)(B+\log m))$ bits, built by prefix summation and ordered indexing. Execution needs a lookup and a $B$-bit add and shift. Inversion uses a lookup, logarithmically many endpoint comparisons and subtraction. No list of all copies is needed. [05E](COMPOSE.md) separately charges receipt stack, input tape, depth counter, retained actors and population equations.

## 4. What a certificate means

[Fork-beal §§3.1–3.3](https://github.com/WILLxORxBILLY/obelisk-everything/blob/35dd66849f303464364d5025ab595e9f7a8d2b83/new/fork-beal/after/sensitivity/CAPACITY.md) uses $2d$ different input letters. [05D](CERTIFICATES.md) gives a separate **binary** strongly connected graph with $3d$ labels. At its tight anchor threshold exactly $2^d$ vectors pass. For powers of two $d$, every one even achieves the optimal live width while only all ones minimizes copies. Ordinary feasibility therefore gives no exclusive answer about an individual certificate bit. The additive gap strengthens the total-verifier barrier. Always supplying polynomially checkable, polynomial-size certificates all of which give valid widths within a fixed additive allowance on the hard image would imply NP = coNP.

[Integration 05](https://github.com/WILLxORxBILLY/obelisk-everything/tree/8870d122d40866769816af8286df8cfd1f970e9f/new/integration/report-05) and [hidden-return 05](https://github.com/WILLxORxBILLY/obelisk-everything/blob/c6fcd103c01c7d57f0946db4dae1bbcb7009957b/new/hidden-return/05/REPORT-05.md) price different resources. [05E](COMPOSE.md) uses compatible profiles before fixing sharp control, checks the spectral pair after synchronization and carries conditioned affine views through reuse. In the native keep example the occurrence counts remain $(1,1)$ and masses are $(0,3)$. Both answers are possible even though the normalized mass on one is unity.

## 5. Evidence and limits

* [Lean](lean/README.md) checks the small-total extraction, paired modular penalty, minimum and bit comparisons, sharp floor slack, endpoint acceleration and sink transport. The complete graph reduction, asymptotic complexity and width arguments are mathematical proofs.
* [Exact checks](evidence/size.txt) include actual opposite-sign wiring on 1,027 labels, and symbolic size accounting for an 81-entry, four-variable example. The latter has a 3,619-bit yes budget and hypothetical no-case cutoff of 3,621 bits. The large graph is accounted for symbolically. Only the small controls are explicitly built. [Width tests](evidence/width.txt) verify separate tree decompositions, including the sharper 190-label path construction.
* [Native programs](native/) execute 62 rows and 15 judgments, including six expected refutations. [Rust tests](tests/guards.rs) compare every native arm step and inverse. The inherited raw certificate generator requests an unavailable unused import. The exact raw artifacts remain alongside strict Lean replays with only that line removed.
* [Independent audit](audit.py) checks the stored LP identities and integer allocations without solving those LPs, and rejects tampered capacities. It uses the previous spectral program separately to rederive the two growth pairs. [Atlas tests](evidence/visual.txt) run offline at six widths. [Peer receipts](evidence/peers.tsv) identify the precise external documents.

All additions are confined to this study. The original compiler and foundational files remain unchanged.
