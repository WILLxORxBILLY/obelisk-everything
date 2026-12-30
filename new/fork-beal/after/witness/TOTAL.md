# A total-language consequence of the cap

[Original criterion](../LISTS.md) · [Independent tuples](../atlas/Independent.lean) · [Trace.lean](Trace.lean) · [Six reports](Trace.log)

## 3. What follows without self-reducibility

Assume a finite cap $c>1$ and put $b=\lceil\log_2 c\rceil$. Then

$$
 \mathbf{NP}\cap\mathbf{coNP}\ \subseteq\
 \{\text{total }b\text{-cheatable languages}\}\ \subseteq\
 \mathbf P/\mathrm{poly}\ \cap\ \mathrm{EL}_2.
$$

In particular **any total language in NP and coNP which is self-reducible in the sense below belongs to P** under the cap hypothesis. This is a conditional application of a published theorem.

1. Fix such a total language $L$, initially without self-reducibility. On string $a$ use a bit $y$ to select its positive or negative verifier, with certificate $u$. The accepted relation has at least one witness for exactly one bit, $\chi_L(a)$. Ordinary uniform circuit encoding with gate equivalences and an output unit produces a one-bit promised CNF $E(a)$ on **every** string. No negative verifier for arbitrary SAT was assumed.
2. Let $t=2^b$. The capped panel reads all ordered $c$-tuples from $t$ independent formulas. Its transcript alphabet at this **fixed** $t$ is finite. Each transcript's menu of actually realized answer vectors has at most $c\le t$ possibilities. All menus together are a finite table. Thus on any $t$ strings the membership vector is polynomial-time enumerable with at most $2^b$ candidates. The table is existentially fixed once. No efficient way of learning it from a panel is claimed. This is the constant-arity enumeration criterion for $b$-cheatability. At $c=1$ a unary menu already determines the bit.
3. Apply Amir, Beigel and Gasarch, [author version](https://www.cs.umd.edu/~gasarch/papers/nonuniform.pdf), [published article](https://doi.org/10.1016/S0890-5401(03)00091-9), Fact 2.17, Definition 2.18, Corollary 3.9 and Theorem 3.23. The order for self-reducibility must be polynomial-time decidable with polynomial bounds on descending chain lengths and predecessor sizes. The polynomial-time oracle computation for the **same total language** must query strict predecessors. The extra-low class notation follows that article.

Step 2 works on the union of a disjoint NP pair as a promise too. No total extension with the same guarantee follows by filling illegal inputs with defaults. [Trace.total](Trace.lean) proves the finite bound pulled back along any correct representation, assuming `¬Big Q (r+2)` with room for $r+2$ words and $c=r+1$. `Trace.small` bounds the exact menu. The polynomial encoding, fixed table argument and applications of published theorems are written proofs.

## 4. Succinct certified histories and independent bits

A deterministic procedure may adaptively request promised prefix bits. Assume polynomial total time including writing every query and a guarantee **only on the true path** that each query is promised. Pad stopped traces by trivial known queries up to the polynomial bound. A certificate supplies the transcript with a sparse satisfying assignment for each query. Replay the deterministic procedure on these replies and verify each assignment, including its claimed prefix. The first wrong bit would be attached to the same query as on the true run. This contradicts uniqueness there. Spurious later off-path queries cannot repair it. Conversely the true path has these witnesses. [Trace.transcript](Trace.lean) proves uniqueness for causal queries, with no hypothesis on off-path formulas. `only` checks the one-bit semantics.

On a **total** domain each Boolean readout of this trace has both positive and negative polynomial certificates. Thus it belongs to NP and coNP before any cap hypothesis. Section 3 applies also to the total language of indexed trace bits, with a fixed value at illegal indices. A succinct description of a tree alone gives no guarantee of short paths.

More generally every bit of a polynomial-length uniquely determined transcript with a polynomial existential verifier has a one-bit promise representation, even on a partial input domain. The same fixed tuple panel gives polynomial-size local constraints on any independent list of these bits. Every simultaneous solution projects on each $c$-tuple into the corresponding local support. Hence at most $c$ solutions survive, since $c+1$ different words would separate on at most $c$ positions. See `Trace.local_limit`. The true word survives. The same bound applies to every nonempty prefix using only its internal tuples. Passing the local tests need not certify global attainability.

* A unique polynomial-length witness has a single-valued relation for its coordinates. When witnesses vary, separate projections can mix incompatible completions. [The native fixture](native/README.md) admits 00 and 11 but neither 01 nor 10.
* If a menu includes a complete witness and a polynomial check excludes every wrong candidate, exactly one candidate survives. A prefix menu does not supply that check. Certifying the first witness in lexicographic order would additionally require ruling out earlier completions or another proof of single-valuedness.
* [Guard.survival](Guard.lean) represents arbitrary CNF satisfiability by one proposed suffix fix on an easy promised base. A total, always correctly certified promised path answering that validity test would put SAT in coNP via its rejecting traces. This implies **NP = coNP independently of the cap**. A promise to answer the original prefix does not supply this path.

## 5. Size accounting

In the [atlas format](../atlas/scale/README.md), $V$ variables and clause lengths $\ell_j$ use
$$
H=g(V)+g(k)+g(C+1)+\sum_j\left[g(\ell_j+1)+\ell_j(1+\lceil\log_2 V\rceil)\right].
$$
For a verifier circuit specialized to its input, with $a$ binary AND gates, $b'$ NOT gates, $p$ certificate bits, one prefix bit and a designated output wire, Tseitin equivalences give $V=1+p+a+b'$, $C=3a+2b'+1$, $L=7a+4b'+1$. There are $2a+2b'$ binary clauses, $a$ ternary clauses and one unit. Constants can first be folded or added as extra fixed wires with a unit each. The cost is $O((a+b'+1)\log(V+1))$ bits for this layout. A conventional fixed multitape time-$T$ verifier has a uniform polynomial tableau, for instance $O((T+N+1)^2)$ cells on inputs of length $N$ with the certificate tape within this bound.

With $m$ queries and total explicit query length $S$, sparse certificates use at most $S$ bits before framing. Boundaries and indices can be recovered by replay. A list of $m$ formulas of at most $H_*$ bits each uses at most $g(m)+mH_*$ bits. The recoded panel emits $m^c w2^{k2^c}$ bits at fixed prefix $k$ and panel width $w$. [Packing costs](../atlas/ORDER.md#5-sizes-and-uniformity) include fresh variables and changed literal widths. These are polynomial for fixed $c,k,w$. A transcript table for growing $m$ cannot be declared a fixed program. The argument never unrolls all adaptive runs.

The cap on the actual CNFs remains open. The [order theorem](../atlas/SWITCH.md) has no size bound on its realization lengths.

## 12. Excluding total validity histories under an intermediate minimum

Here $c$ denotes the **minimum endpoint in the profile**, so $1<c<\infty$ includes the lower premise $h(1)=2$. This distinction is essential.

**Conditional consequence.** If $1<c<\infty$, then $\mathrm{NP}\ne\mathrm{coNP}$. Indeed, if NP were closed under complement then SAT would be among the total languages covered in section 3. It would be cheatable. [Amir, Beigel and Gasarch, Corollary 3.24(i)](https://www.cs.umd.edu/~gasarch/papers/nonuniform.pdf#page=19) would then imply P = NP. But existence of a satisfying assignment with a specified first bit is an NP predicate on all well-formed formulas, using a sparse certificate. Under P = NP this gives a polynomial-time bit on the whole promise, contradicting $h(1)=2$.

Consequently, under NP = coNP the cap has only two possibilities. Under P = NP it is 1. Under P different from NP together with NP = coNP it is infinite. This argument does **not** establish any of these premises. The lower premise alone rules out P = NP. The quantitative finite upper premise is what also rules out NP = coNP in the intermediate case.

Two concrete obstructions follow under $1<c<\infty$.

1. A total sound and complete polynomial certificate of the exact guarded survival bit in both directions cannot exist. In particular there is no polynomially bounded causal history of promised queries with such a total readout. The rejecting trace would give a polynomial verifier for unsatisfiability by section 4. This obstruction applies even with many verifying histories if all accepted readouts are correct.
2. Fix $t=2^{\lceil\log_2 c\rceil}$. No deterministic polynomial-time list of at most $c$ words can be guaranteed to contain the true **survival** vector for every $t$-tuple of independent guarded fixes. Otherwise SAT would be cheatable by the very same enumeration criterion applied to the $t$ arbitrary source formulas. Yet the finite cap gives this list bound for the **prefix labels** of every $t$-tuple of promised formulas. The guard construction makes the change of question explicit. This rules out a uniform conversion with those guarantees, even when the sizes of every queried formula and of every witness are polynomial.

The second obstruction concerns deterministic enumeration on arbitrary independent inputs. The [hierarchy result](OMIT.md) handles a different condition, existential certificates for possibly different lists on nested inputs. At the same arity, deterministic lists on all inputs suffice for the nested certificate condition. The reverse implication has not been shown.

The exact published definitions and corollaries were checked against the long version of *Some Connections between Bounded Query Classes and Non-Uniform Complexity*, SHA-256 `812f30856e283a479985968dc6049f119d9f473e589b142b0b270c5656aa63f0`. These are applications of that work and the Lean-checked reductions. The external complexity theorems have not been re-formalized here.
