# Eight more contacts cannot rescue the trace input

**Computer-assisted theorem.** In the stationary hidden-qubit model, every exact deterministic recovery from the two-label input below requires **at least nine more raw contacts**. The continuation can use arbitrary feedback, extra paired blanks, refinements, and all discrete free operations of [Correspondences 27](https://github.com/WILLxORxBILLY/obelisk-everything/blob/3c73af1df93dd9059a37dc08d7b0c58c6cca9f3b/new/correspondences/27/Theorem.md). No sign-purchase, width or packet restriction enters.

| Initial operations of the [1948 implementation](../causal-reuse/REPORT.md) on the specified branch | Previous total lower bound | New total lower bound |
|---|---:|---:|
| Through the raw sign read at bit 6 | 14 | **15** |
| Omit either Bell visit | 13 | **14** |
| Omit both Bell visits | 12 | **13** |

In particular even the four-call version is excluded at twelve. The [unrestricted cut theorem](CUTS.md) gives separate necessary conditions on **every** exact twelve-contact tree. No proof here forces such a tree through the trace input. The general interval stays [12](../phase-lift/README.md)–[34](../causal-reuse/README.md).

![Rounded single-report capacity and measured search sizes](recovery.png)

[Counts](counts.txt) · [Replay](replay.txt) · [Haar bounds](HAAR.md) · [Handoff](HANDOFF.md) · [Ledger](LEDGER.md)

## Which input is excluded

Each contact on occupations h and $h\oplus r$ preserves them, announces r and applies the unknown fixed matrix $M_{r,h}$ on the same private qubit. Put $X_{r,t}=(M_{r,0}+(-1)^tM_{r,1})/2$, and $G_j=(|0000\rangle+(-1)^j|1111\rangle)/\sqrt 2$. The conditioned input, ignoring a common nonzero scalar, is

$$\sum_{y,u}|G_y G_u\rangle\otimes X_{0,u}\operatorname{tr}(X_{1,y}) Qm.$$

Here m is arbitrary and Q is a common generically invertible polynomial right factor. Known free frames, common paired spectators and exchange of the two report names are allowed.

For the four-call version, open x and y on fresh paired Bells with both reports one, then visit x complemented as in bit 8 of the schedule. Read the minus sign of x by the raw sign replacement with report zero. The first and third phases are opposite on this branch. For $C=X_{1,0},D=X_{1,1}$ their sum with the complement sign gives
$$C X_{1,y} D-D X_{1,y} C=\operatorname{tr}(X_{1,y})(CD-DC).$$
The last call contributes $G_u$ and $X_{0,u}$. The two optional positive-tag Bell visits put extra factors on the left and right of the commutator inside Q. See the [exact branch derivation](../trace-rescue/README.md#2-a-four-label-input-at-call-six) and [raw operation and corrections](../causal-reuse/REPORT.md). In all cases Q cancels by adjugation. A diagonal C with distinct nonzero entries, swap D and $X_{0,0}=I$ witness generic invertibility. No inverse is performed. Exactness on physical devices implies polynomial identity by varying all diagonal phases in arbitrary singular-vector frames. These nonzero branch polynomials therefore have physical witnesses.

The simulation uses the four labels uniformly. The two sign averages give mixtures of sharp occupations, hence paired states. Conditioned on the labels, the phase-index construction is stabilizer coherent. Neither property requires a physical mixture over the true labels.

## Continuation test for general cuts

More generally suppose a cut has visible normalized kets $V_x$ indexed by binary labels x, with $\sum_x|x\rangle V_x$ proportional to a stabilizer ket and the uniform visible mixture paired. Suppose the conditioned amplitude is $\sum_x V_x\otimes P_x Qm$ with a cancellable common Q. For each future report s of length k, form the polynomial columns
$$F_{x,t}=X_{s_k,t_k}\cdots X_{s_1,t_1}P_x.$$
Use Gaussian integral coefficients after clearing common scalars, or supply a proven support test separately. This also describes the empty cut by one label with $P=I$. The computation here specializes to the displayed two-label input.

On a fixed fully refined transcript take a forbidden output stabilizer bra and spectator coordinates. If its memory polynomial is zero, the scalar coefficient vector v on $(x,t)$ obeys $\sum v_{x,t} F_{x,t}=0$. The vector is proportional to a stabilizer ket. Prepare the coherent labels in the calculation, append uniform t, control the occupation signs and use the fixed Clifford and projection sequence of the record. After dividing by a nonzero entry all nonzero coefficients are Gaussian units by Pauli transport on the support. Reduction modulo $1+i$ makes each unit one. Thus the **indicator** lies in the binary kernel. This is a one-way implication. Binary cancellation, including cancellation of even multiplicities, can overestimate what is possible.

[kernel.cpp](kernel.cpp) writes y,u at the high end of the word. It sums the two diagonal entries at y with no path transition and reads the first row sum of the remaining product with $X_{0,0}$ diagonal. It separates multidegrees and eliminates equal monomials exactly as in [the earlier generator](../trace-rescue/README.md#operator-columns). At most ten factors are used. Four bits per matrix entry exponent suffice. Singleton groups cannot vanish, as setting all four matrices to $\operatorname{diag}(1,0)$ gives one in the binary test.

## Probability available to polynomial identities

Track a nonempty uniform affine sampled set A and a superset B of the actual enlarged affine domain D allowing even forced phases both values. Initially all three are the full label set. At fixed phases every live ket has the same norm, the same unsigned tableau and affine signs. A fixed phase difference translates that tableau by a Pauli and preserves pairing of the mixture on A. Consequently each translate of A in D is also paired. See [the tableau proof](../phase-deadline/README.md#3-a-paired-simulation-with-a-uniform-affine-posterior) and [the translation proof](../interval-phases/README.md#3-an-obstruction-at-every-ray-count).

Use the following obligations for the **sampled** trajectory.

* A forced raw report may have either name. Append zero to A, both bits to B.
* A pointwise fair raw report requires both children with both bits appended to both sets.
* A split uses a single affine equation on the past. Partition both A and B by that equation. Require both children. A free split stops there. A raw split additionally appends both bits on both children. Allow both assignments of the reports.
* Free operations without a sampled split preserve the test on a positive child. Extra restrictions on B can be forgotten.

For a nonempty paired translate, run the future simulation starting with that translate. At each terminal allow a phase if it is in the union of supports of kernel vectors supported inside the extensions of B. This upper bounds the fraction of forbidden probability attributable to coordinates with **zero formal polynomial** by one on allowed phases and zero elsewhere. Future free processing is included in the bra. For any fixed future raw report choice and upper bounds x,y on the two appended phases, the new upper bound in units of $1/q$ is
$$T_q(x,y)=\max\{x,\lceil(x+y)/2\rceil\}.$$
Indeed the appended phase is zero or uniform. Take the maximum over report names. Free randomness and report probabilities average values and cannot exceed the maximum. This bound only uses the old B extended by all bits, even if the translated simulation makes different future choices of which bits to sample.

An exact controller has **only** zero-polynomial forbidden coordinates. Yet the average miss from a paired mixture is at least half, since a sharp matching edge at a cat endpoint exchanges the target subspace with an orthogonal subspace. Hence the sum of the upper bounds on A must reach $q|A|/2$. The same is necessary on each translate contained in D. A translate intersecting D lies wholly in D. Remove any failing translate from B and repeat. The code can stop early, retaining a larger B. B need not remain affine. The test is stronger than asking whether an extension exists. For instance at phase capacities zero and one the parent gets only one half.

## How the search was made finite in practice

[solver.cpp](solver.cpp) uses exact sets. Hashes only index caches. Eviction can repeat work. A sentinel one precedes the report bits in r. Nonterminal calls decrease the remaining depth or, at a free split, strictly decrease the sampled size.

1. Row-reduce each binary kernel and separate connected components of the row supports. In systematic coordinates $[I\ R]$ the parity-check matrix is $[R^T\ I]$. For the allowed columns eliminate just their parity-check vectors, tracking the column combinations. Dependencies obtained at zero residual form a basis. Their bitwise union is precisely the possible support. One-row components require their whole support. No singleton dependency exists. The maximum width is checked against 128. Direct primal restriction independently checks nine masks for every report, including empty and full.
2. The full search uses $q=2$. Two planes encode positive and full capacity. With child planes l,h the output planes for one report are $l_0\lor l_1$ and $h_0\lor(l_0\land h_1)$. [E](E.obl) and [U](U.obl) derive these gates with other and change, then force equality with the nine arithmetic cases. Both carry mutations fail.
3. For an inherited equation e use $q=4$ and pack all e in parallel. At a terminal, restrict the kernel separately to each half of e and take the union. The phase fixes which half can contain it. Only padded equations with zeros on all future slots are queried. Every tested equation predates the last slot, so bit j can represent $e=2j$. The function edge adds the quarter indicators with binary carries. At a terminal it also tests the [implicit dead phases](../phase-lift/PROOF.md) separately. All submasks of the bitwise OR of A outside A are dead, because each set bit was available in the sampled experiment. Intersecting the two possible-support sets can only overestimate the support with both restrictions. The threshold is a power of two since A is affine. [Lean](Capacity.lean) checks both rounding laws.
4. The auxiliary survival test on a mask m asks at the terminal whether **some** submask can be allowed. At an internal node it takes the OR of the two forced possibilities on $2m$ and the conjunction of both open possibilities on $2m+1$. Failure excludes every nonempty sampled subset of the submasks by controller induction. Free splits keep the subset property, raw splits still need both reports. W stores failure without an inherited equation.
5. The preliminary search cheap forgets B. Above 16 points it may pass without deciding. Otherwise it tries each partition once using independent pivot bits of the sorted affine list. In increasing binary order, the point at zero-based index $2^j$ first differs from the minimum at the j-th lowest varying pivot, by binary echelon form. These pivots give a full dual chart. Both children must admit **the same** ambient equation realizing the partition. The recursive preliminary tests can forget that equation. In the main search, every equation already constant on B must also pass. It enumerates all nonconstant ambient splits, discarding duplicate cuts on B. Neither preliminary rejection nor translate removal assumes a free way to learn a phase.

| Suffix | Reports | Kernel rows | Direct checks | Main tests after early screens | Escape |
|---:|---:|---:|---:|---:|---|
|7|128|3,848|1,152|51,203|No|
|8|256|19,155|2,304|1,672,177|No|

Padding on isolated sharp blanks covers shorter deadlines. The result is a classical finite exclusion. Polynomial tables have exponentially many words. With untrimmed affine domains there are $2^{O(n^2)}$ pairs of affine sets in n bits. Arbitrary retained unions of translates allow a conservative $2^{2^n}$ bound for B. Bounded caches do not promise one expansion per state. No efficient asymptotic compiler, hardware timing or optimal recovery at nine follows.
