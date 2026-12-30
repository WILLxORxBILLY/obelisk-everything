# Report 03 · Legal anchors and failed fixes

[Offline explorer](bridge.html) · [Exact JSON](bridge.json) · [Proof and replay index](README.md) · [Previous report](../witness/REPORT.md) · [Historical evidence](../../PROVENANCE.md)

**Status.** New work from `aca20c4785271d04a463319d147df7dd2f5d7c24`. All statements concern the [original ordered CNF promise](../PROMISE.md) or explicitly marked controls and consequences. No foundational rule has changed. The actual cap, unrestricted certified omission for $m\ge2$ under an intermediate cap, and P versus NP remain unresolved.

## 1. The strongest uniform implication

**A finite endpoint implies NP = RP.** This is a conditional consequence of the prior bounded enumeration result and the published zero-versus-one theorem. The reverse implication has not been shown. [Proof, exact promise and citations](SEPARATOR.md#15-what-follows-from-the-existing-enumeration-facts)

For every fixed positive prefix length $k$, [the profile](../CAP.md) is $h(k)=\min(2^k,c)$. The minimum ranges over fixed finite polynomial-time panels on **all lengths**. It does not range over separate advice at each input length. The following table is a list of implications, with no assumption that any disputed class equality or inequality holds.

| Premise | Consequence |
|---|---|
| $c=1$ | Uniform recovery of the promise bit, hence of every fixed prefix. NP = RP. |
| $1<c<\infty$ | NP = RP, P differs from NP, and NP differs from coNP by [the total-language obstruction](../witness/TOTAL.md#12-excluding-total-validity-histories-under-an-intermediate-minimum). |
| NP differs from RP | $c=\infty$. Every fixed-width panel leaves the full cube on some record. |
| Some disjoint NP pair lacks polynomial-size separators | $c=\infty$ by the direct legal-anchor proof. |
| P = NP | $c=1$ since existence of a completion with a given first bit has short certificates. |

The zero-versus-one argument uses **complete, directly checkable words**. Its width bound holds even when the raw records came from failed inputs, but inclusion in a menu is required only for legal lists. A false assignment cannot pass a direct witness check. A prefix with several completions need not be directly checkable. The result gives no missing negative certificate for a failed restriction. Even NP = RP would allow error on positive instances and would supply no general polynomial certificate of impossibility by itself.

## 2. From promise cheatability to separators

[Proof](SEPARATOR.md) · [Interactive view](bridge.html#anchors) · [Static matrix](figures/anchors.png)

The exact tuple version uses pairs of NP predicates on the domain where exactly one accepts. Both predicates may accept outside it. Requiring a disjoint pair everywhere would change the converse. A finite cap gives menus of size at most $c$ at every fixed arity. A fixed list of $2(c-1)$ positives leaves at least half of its single flips missing. Swapping the tested point through the positions yields a block of $2c-3$ legal anchors covering half a slice, with zero negative errors. For $c>1$, at most $(n+1)(1+(2c-3)n)$ bits of advice suffice at length $n$. A single list of blocks works for the entire slice. This also proves $(\mathrm{NP}/\mathrm{poly})\cap(\mathrm{coNP}/\mathrm{poly})=\mathrm P/\mathrm{poly}$ under the hypothesis.

At $c=2$ the exact guarantee for a block on $N$ positives is at least $\lceil (N+1)/2\rceil$. The odd cyclic comparison realizes equality. Its actual tagged formulas have $p+1$ clauses and $9+7p+g(p+2)$ bits. At $N=7$ every positive anchor covers four out of seven. Every negative fails. The same example allows direct reading of a unit, so it cannot witness a lower bound for arbitrary panels.

## 3. The nested question

[Guard and omission proofs](OMISSION.md) · [Equal-length examples](figures/escape.png) · [Native cases](figures/guards.png) · [Tail descent](figures/tails.png)

A certified omission is a polynomially verifiable exclusion of one of $m+1$ ranks. At least one certificate must exist on each nested tuple. All accepted certificates must be sound. No membership test for nesting is required. Three different levels of information give different conclusions.

1. **Guaranteed prefix answers alone fail unconditionally.** Two independent guarded fixes realize all three ranks with old record 11. A permitted reply of 1 on failed calls keeps this record unchanged. Their committed pair needs 81 bits with framing. The native checks include infeasibility and affine exceptions.
2. **Arbitrary syntax with a sound total verifier.** Such a verifier gives an existential complement test with at most $m-1$ negative strings as unverified length advice. [Tail.advice](Tail.lean) proves that one tail works for the entire slice. This is stronger information about the shape of the advice than a circuit existence result. The [previous Boolean hierarchy consequence](../witness/OMIT.md) also applies. Under an intermediate cap the tail cannot always be chosen with sound and complete polynomial certificates for an NP-complete predicate.
3. **One common certified omission on a narrow family.** For each negative $G$, require just one common omitted rank across the equal-layout lists with $b$ live copies of $G$ and $m-b$ contradictions, $1\le b\le m$. Existence of a verifier with this extra property is equivalent to NP = coNP. On the actual $m=2$ paired layouts a verifier under NP different from coNP must sometimes give incompatible exclusions with identical survival word 00. For one and the same arbitrarily long negative source it must then exclude ranks 2, 1, 0 on the three tests in section 2.3. This does not classify all possible syntax-sensitive verifiers.

The small paired data use $G=(w)\land([w=d])$. The three padded components have 110 bits before and 117 after commitment. The two-formula list has 223 or 237 bits including its header. These fixtures check the layout, not membership in a verifier-dependent exceptional set. [Exact size formulas](OMISSION.md#24-actual-input-lengths)

## 4. Which cost and which support?

[Scale view](figures/scale.png) · [Tag proof](../witness/TAGS.md) · [Chart boundary](../atlas/scale/README.md) · [Full-word view](figures/word.png) · [Blueprint proof and sources](READINGS.md)

For two tagged slots the exact shared product cost $p+1$ can coexist with maximum list support $2^m$, 2 or 1 at the same triangular rank. At zero paid cost, external decoding needs respective widths $2p+1,2p+2,2p+2$. The separate chart plot uses the entire address table in its clause count. Each point is a sufficient finite bound. The unbounded order theorem alone controls no input length. No panel-independent uniform hard family is deduced from either plot.

The full alternating stop word has $n!$ hits. At $n\ge1$ there are both hits and misses regardless of weights. Its unnormalized mass is a permanent. Restricting a record to zero-mass hits gives Force Is and no normalized ratio. This is a direct check of the difference between occurrence, count parity, Force and mass.

## 5. Evidence boundary

[Fresh Lean rebuild](rebuild.log) · [Native check and single reversals](native/verify.log) · [Exact fixtures](build.log) · [Browser replay](render.log)

The new Lean declarations cover finite menus, one-sided safety, the averaging and covering argument, descent, simultaneous exclusions, commonality and Blueprint counts. Native Obelisk checks the three finite guarded patterns. Circuit simulation, encoding estimates, advice classes, the application of published theorems and the NP instantiations are written proofs. No machine-checked proof of a class equality is claimed. The [verification index](README.md) records exact commands and limits.
