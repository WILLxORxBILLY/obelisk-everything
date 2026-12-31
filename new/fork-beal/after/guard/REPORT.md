# Report 10 · Can a guard save just one witness?

[Interactive atlas](atlas.html) · [Data](atlas.json) · [Proof and verification index](README.md) · [Report 09](../factor/REPORT.md) · [Starting revision](https://github.com/WILLxORxBILLY/obelisk-everything/commit/77517c73ca62de32de7e17e91ad4b2b8122788ab)

**The general uniform construction remains open.** Requiring just one verified hit removes every unconditional obstruction based solely on the size of a representation. A single equality test around a successful word has rank one across all cuts. Computing which test to write is precisely deterministic dense search. This report gives an exact derandomization criterion, a reduction to circuits with extremely few misses, and an unconditional obstruction to saving a substantial fraction of the witnesses by low-rank guards.

## 1. The exact gap

Let $S$ denote deterministic polynomial-time search on fully disclosed Boolean circuits with at least half the seeds enabled. On promised inputs the algorithm must return a real successful word. A generator returning polynomially many guarded computations counts as a solution if their generation, extraction, decoding and independent verification together use polynomial time and produce at least one success. A list of candidate branches with no such extraction guarantee does not suffice. If a decomposition means full coverage instead, see §4.

[Full proof](ONE.md) · [Single-witness plate](figures/witness.png)

**The following have exactly the same strength.**

* Uniformly produce a decomposition preserving one verified witness. Even one sound singleton would suffice.
* Solve $S$.
* Put Promise-BPP in deterministic polynomial time.
* For every inverse-polynomial tolerance, uniformly supply an efficient guard on prefixes whose passing prefixes always have a passing continuation and whose passing leaves are actual witnesses. The fraction of the original cube lost from the successes can be made smaller than that tolerance.
* Solve $S$ just on circuits with fewer than $2^{\lfloor r^\gamma\rfloor}$ failing seeds out of $2^r$, for **any one fixed rational** $0<\gamma<1$, with the small-arity convention of [§1.2](ONE.md#12-almost-every-seed-can-work-and-the-same-uniform-problem-remains).

The standard equivalence with Promise-BPP, Promise-RP and additive approximation is due to prior work, see [Fortnow, Theorem 2.7](https://lance.fortnow.com/papers/files/hsg.pdf#page=3). The prefix construction uses decreasing density thresholds. The first failed prefix cylinders are disjoint. This bounds the total lost mass while leaving a genuine continuation after every admitted choice. The prefix test has no low-rank requirement.

## 2. How close to unanimity is enough?

[Joint-list proof](LISTS.md) · [Pruning plate](figures/pruning.png) · [Rare misses](figures/rows.png)

Take the original $D_m$ of [Report 05](../exclusion/PROMISES.md) on $m+1$ colours. On a legal instance there is one common nonblank colour with mass at least half, and no other nonblank colour ever appears. The algorithm excludes a colour different from it. Fix $m\ge1$.

| Assumption or task | Exact implication |
|---|---|
| $D_m$ alone | A deterministic list of at most $m$ answers to joint legal zero-error queries. The general search consequence is open. |
| Allow blanks and up to a known polynomial number of wrong nonblank seeds, retaining correct mass at least half and strict predominance | Equivalent to $D_m$ by counting repeated colours in translated windows. |
| Always enabled, fewer than $2^{\lfloor r^\gamma\rfloor}$ wrong seeds, same conventions as §1, exclude a wrong colour | Equivalent to $S$. |
| One wrong joint vector excluded on any fixed positive number of simultaneous constant-gap acceptance questions | Equivalent to $S$. |
| $D_m$ together with $\mathrm{prBPP}=\mathrm{prZPP}$ | Equivalent to $S$. |

In particular **under $D_m$ the missing condition is exactly $\mathrm{prBPP}=\mathrm{prZPP}$**. The [certified derandomization criterion of Li, Pyne and Tell, Definition I.14 and Theorem I.15](https://ieee-focs.org/FOCS-2024-Papers/pdfs/FOCS2024-1oojWxXs5YAKfs3z3lBRMF/167400b500/167400b500.pdf#page=6) gives a separate equivalent statement of this extra premise. Its dense coNP property is a specific condition on a certification procedure.

The key reduction keeps a list of prefixes. The two children of each surviving prefix have unknown densities. At most $2m$ coordinates are in play. Ask for joint vectors of threshold bits on $K=2m(m+1)+1$ shifted grids. Each density can spoil just one grid. One failed comparison can spoil that whole joint answer. Retain vectors supported by at least $K-2m$ distinct grids up to tolerance and take separated representatives. If $m+1$ survived, some grid would have to support them all. The list guarantee forbids that. One representative stays close to the true density vector. Keep each representative's best child. At the last depth the best remaining density is at least $3/16$, hence a verified word exists. The integer and packing steps are [checked in Lean](Packing.lean).

This closes a gap between list production and extraction **for bounded-error comparisons**. An ordinary erroneous threshold test is illegal for $D_m$ even when its error is tiny. The 11-bit control deliberately spoils four phases at once. All 14,641 tested combinations of decoys on these phases leave the true maximum available. The general proof permits arbitrary invalid replies. The witness test rejects one of the two final candidates.

## 3. A uniform construction for arbitrary syntax, with one remaining cost

[Extractor construction, black-box limits and multiplicity](ONE.md) · [Lean](Rows.lean) · [Exact small controls](rows.json)

For every input circuit one can actually construct polynomially many first-success guards on a new tape. They preserve **every original success** under decoding. Fewer than $2^{\lfloor r^\gamma\rfloor}$ of the new $r$-bit tapes fail. In the version with an independent translation, any set of original successes gains at most a polynomial factor in raw mass under decoding. The source is a composition of disclosed gates and the [Guruswami–Umans–Vadhan extractor, Theorem 1.5](https://salil.seas.harvard.edu/sites/g/files/omnuum4266/files/salil/files/acm2009.pdf#page=4). Enumerate its short seed in the circuit. A large set of completely missing rows would contradict extraction for the old enable predicate.

It remains to **find the new tape**. Merely taking the first polynomial number of tapes can visit only misses. There exists even an entire live cylinder obtained by fixing $\lfloor r^\gamma\rfloor$ bits, since the projections of the holes cannot fill that prefix space. Its existence supplies no efficient way to locate it. A proposed witness can always be checked without certifying a whole cylinder.

For black-box row constructions making at most $Q$ old probes per row, some original dense table can force at least $\min(2^r,\lfloor2^{n-1}/Q\rfloor)$ missing rows, by simulating all-negative transcripts on selected rows. This also tolerates adaptive probing. Thus polynomial sampling cannot uniformly reduce the log of the exception count to a subpower of the output arity. A construction reading the entire gate description is beyond this probe bound. No computational lower bound for such a construction follows.

## 4. Why preserving mass is different

[All-field proof](BAND.md) · [Second binary-field proof](RESIDUE.md) · [Circuit](figures/circuit.png) · [Rank](figures/rank.png) · [Residues](figures/residues.png)

An explicit exact-half family blocks **every** union of polynomially many sound low-rank subfunctions from retaining more than $2^{-\Omega(n)}$ raw mass on $n+1$ bits. This holds across all fields. Each route may use a different cut, order or tree. One balanced cut with polynomial rank per route suffices. The source length and tagged CNF length are both $\Theta(n\log n)$. The bound survives a sufficiently small linear number of adaptive affine readings or edits with the specified raw-coordinate semantics.

Count disagreements over edges of a bounded-degree expander and compare to the middle. A bit $z$ selects the accepting side. A balanced cut leaves a linear induced matching. Near the threshold, order passing diagonal points by a row contribution. Well separated points force a triangular minor on every sound route. Packing the diagonals gives a binomial tail per unit of rank. The mass far from the threshold is exponentially small by bounded differences. The [Lean proof](Triangular.lean) checks the signed shift, triangular minor and packing count. The expander bound and asymptotic proof are mathematical.

A second family counts pair products modulo three. An intersection mask over the binary field isolates the accepted diagonal on a large grid. Reversing its sign can introduce spurious off-diagonal hits. Both examples have trivial single witnesses. Their point is that accurate representation of many witnesses can be exponentially harder in this model than selecting one. A rank-one candidate set can also name invalid pairs. The obstruction requires soundness after verification.

## 5. Original semantics and scope

The [December 21 evidence](../../PROVENANCE.md) asks about a fixed number of independent answer bits on **one attained panel record**, for every finite panel of polynomial-time questions on the whole syntax. The [independent word-cube proof](../../Cube.lean) obtains odd cells from a minimal nonzero product moment. Many witnesses carrying the same prefix never give this conclusion about different labels by themselves. A positive count can be even. An enabled seed gives a complete model through the original gate equations. A unique extendible prefix follows from common payload and nonempty support. Free formation of affine combinations, paid [shared products](../../Algorithm.lean), arbitrary mathematical decoding and polynomial executable selection keep their separate costs.

[Native controls](native/README.md) use the actual Force, covers and build judgments. On $z\oplus x_1y_1\oplus x_2y_2$, one guarded word certifies the common prefix. The complete enabled set has 16 words. A sound rectangle holds at most four on the stated cut. Both claims are compatible. [The general rectangle proof](native/Orthogonal.lean) uses character orthogonality.

Under the [previous finite-cap equivalence](../sensitivity/COLOURS.md), $c\le m$ gives $D_m$ and $\mathrm{NP}=\mathrm{RP}$. Under **that premise**, the extra bounded-error to zero-error condition above is equivalent to $\mathrm P=\mathrm{NP}$ by the search equivalence and exact self-reduction in the reverse direction. This is a conditional comparison. No cap, class equality or separation is assumed. The [Report 08 relativization consequence](../propose/ORACLES.md) remains in force. Nothing here turns an invalid exclusion answer into a witness.

**Open target.** Exploit the syntax of the new almost-full predicate to select one live row without materializing the holes. Polynomially many holes are handled by a scan. For every fixed positive power in the log of the allowed count, a uniform solution already solves the original problem. Intermediate scales, including a quasipolynomial bound on the number of holes, remain outside these two arguments.
