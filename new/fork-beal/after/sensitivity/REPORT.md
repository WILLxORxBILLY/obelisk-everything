# Report 04 · What syntax must reveal

[Interactive atlas](atlas.html) · [Exact data](atlas.json) · [Proof and replay index](README.md) · [Primary sources](SOURCES.md) · [Report 03](../bridge/REPORT.md)

**Finding.** The existence of a certificate for an omitted rank would force substantial dependence on formula syntax, even where every assignment and every failed restriction agrees. One fixed certificate would distinguish a single corner of an arbitrarily large sign cube. Separately, the converse to the finite-cap implication can be stated with an exact extra deterministic guarantee on dense, single-colour circuits.

These are conditional implications and finite obstructions. We do not know the actual minimum cap, whether a general syntax-sensitive omission verifier exists in the intermediate case, or whether NP = RP alone implies a finite cap. The results do not establish deterministic isolation or selection for arbitrary satisfiable formulas. No general isolation procedure is proposed or tested. No new foundational rule is introduced.

## 1. One certificate on a whole cube

[Theorem, lengths and proof](FIBRE.md) · [Native sign cases](native/README.md) · [Cost figure](figures/cost.png)

An omission certificate must exclude a false rank $j$ of the nested survival pattern $1^t0^{m-t}$. Some certificate must exist and every accepted one must be sound. There is no correctness premise on a nonnested list or an infeasible prefix query.

Assume NP differs from coNP, a consequence of **both** bounds $1<c<\infty$ in [report 03](../bridge/REPORT.md). For each fixed $m\ge2$, each such verifier and each positive polynomial-time polynomially bounded sign length $d(n)$, there are arbitrarily long negative sources $G$ of length $n$ with a common guarded tuple having this property.

* Take any accepted omitted rank $i$ and one fixed accepting proof at the tuple.
* There is a $d(n)$-bit cube of syntactic variations with the tuple at zero, the same assignment sets at every vertex and only failed commitments.
* Rank $i$ has a certificate exactly at zero. The fixed proof works there, and no proof of the same rank works anywhere else.

The construction varies signs on a repeated literal of a fresh variable forced to one when the switch is on. It can direct a change toward any possible rank that the verifier might choose. On a positive source, the rank it directs toward would be true. A false exclusion of that rank would therefore be a short certificate of source failure. One NP predicate collects all such events simultaneously. It cannot cover almost every negative source under the hypothesis. This is the point where syntax, and the polynomial bound on its description, matter.

The XOR translation matrix is the identity of order $2^d$. Hence even with unrestricted sharing and free decoding, the exact frontier for this point indicator is $w\ge1$ and $s+w\ge d$. Here $s$ charges products and $w$ counts exposed wires. The cost conclusion applies to the restricted verifier test. The cap panel itself is under no obligation to compute this test. With $d=n$, a committed list has $O(n\log(n+2))$ bits. The bound fits polynomial time.

## 2. A diagonal exception even with syntax

[Full quantifiers](TAGS.md) · [Interactive table](atlas.html#tags) · [Static table](figures/tags.png)

For two guards on $G$ and $G\land F$, there is a stronger restriction. Fix any NP-certified set of negative tags and a polynomial window. At arbitrarily long missed negatives $G$, all certified ranks are 1 on every positive tag in the window and 2 on every member of the specified negative set. Yet on $F=G$ itself the only certified answer is 1. Thus an entire short section that is sound for failure and covers a prescribed negative subset still misses its own negative parameter.

One fixed disjoint coNP pair, defined by unanimity of the same verifier, admits the corresponding embeddings of all disjoint NP pairs with a shared length-$n$ parameter on all lengths at most $n^r$, for each fixed $r$ and infinitely many $n$. The good parameters are not given uniformly. This argument requires actual disjointness. It cannot silently drop strings where both predicates have witnesses. No growth rate is inferred from an infinite sequence of such parameters.

## 3. The Blueprint audit

[Source pins and proof](CAPACITY.md) · [Capacity figure](figures/capacity.png)

At [Blueprint `7ddec84a`](https://github.com/WILLxORxBILLY/obelisk-everything/blob/7ddec84acad45adf724a4f89182199d8e64b6b8d/new/blueprint-cyclic/INTEGER.md) the least positive vector is unique. The NP threshold verifier accepts any qualifying feasible vector. Even the supplied reduction's fresh copy of $Z$ permits multiple witnesses. An independent, strongly connected family with $d+1$ states, $2d$ letters and $3d$ edges has exactly $2^d$ distinct accepted vectors at $X\le1$, while the least vector is all ones.

A sound and complete certificate of the exact least $X$ on the entire always-feasible hard image would give NP certificates for the negative threshold instances and imply NP = coNP, using the source's written reduction. Thus the total exact-value contract is unavailable in the intermediate case. The simple family does have an easy minimum. It demonstrates the verifier distinction alone.

## 4. The extra hypothesis for a converse

[Colour theorem and full cost accounting](COLOURS.md) · [Seed access](figures/colours.png) · [Cap profile](figures/profile.png)

Let $D_m$ mean a deterministic polynomial-time computation on a full circuit description that excludes **one** of $m+1$ colours whenever at least half of the seeds are nonblank and all nonblank seeds give the same colour. Blank is not an allowed answer.

$$
 c\le m\quad\Longleftrightarrow\quad \mathrm{NP}=\mathrm{RP}\ \land\ D_m.
$$

The forward implication includes the [previous written bounded-enumeration argument](../bridge/SEPARATOR.md#15-what-follows-from-the-existing-enumeration-facts) and Valiant–Vazirani. The reverse uses only constantly many maps from a fixed-width prefix alphabet to colours. Any $m+1$ surviving labels could be mapped to all the colours, contradicting a common exclusion. The density guarantee in that direction comes from the RP premise. It is separate from the actual density of satisfying assignments, which can be exponentially small even with a forced prefix.

This sharpens the question to deterministic exclusion in a specified circuit promise. It supplies no derivation of $D_m$ from RP alone. Seeing only seed values has an exact $2^{\ell-1}+1$ worst-case threshold for $\ell\ge1$. This query bound gives no time lower bound against a panel reading the entire syntax. The finite completions even display the colour in output references.

## 5. A selection barrier with a named limitation

[Symmetry theorem](SWAPS.md) · [Interactive witness swaps](atlas.html#swaps) · [Static figure](figures/swaps.png)

The family with one forced prefix and $d$ independent opposite-bit pairs has $2^d$ witnesses and $2d+1$ clauses. Any swap-closed family of subsets containing a nonempty set of at most $k$ witnesses must have at least $\lceil2^d/k\rceil$ members. Equality is attained at every power-of-two $k\le2^d$. Any explicit swap-closed family containing a singleton must therefore contain exponentially many different singletons. Literal order and variable names remain available to the actual panel. This symmetry hypothesis is an explicit limit of the obstruction.

## 6. Evidence boundary

The [fresh rebuild](rebuild.log) checks the finite logical, syntax, counting and rank lemmas. The [native replay](native/verify.log) checks 44 Obelisk judgments and all 44 single reversals. The [data generator](build.py) checks the exact encodings, controls and witness counts. The [browser replay](render.log) checks seven interactive views. The class-theoretic arguments, uniform time analysis, marked-source existence and applications of the cited literature are written proofs. The native dictionary's missing dependency and the alternate certificate checks are recorded in the [reproduction notes](native/README.md). No literature priority is claimed.
