# A single obstruction across all prefix lengths

**New reduction on the actual unique-extendible-prefix promise.** The missing step can be stated as unboundedness. One need not first exhibit exponentially many words behind a single record.

For a positive integer $k$, write $W_k=\{0,1\}^k$. Take **all** ordered CNFs with a designated initial block of $k$ variables and any number of remaining variables. Require exactly one extendible initial word $Y_k(F)$. All suffix completions under that word are allowed. A panel is a fixed finite list of arbitrary polynomial-time Boolean questions of the whole encoding. We use an ordinary explicit CNF encoding supporting variable renaming, concatenation and fresh variables in polynomial time. Decisions on ill-formed encodings can be totalized by a fixed answer. [Historical scope](../PROVENANCE.md#what-the-transfer-actually-says) · [CNF semantics](PROMISE.md)

Let

$$
h(k)=\min_Q\ \max_r\ |\{Y_k(F):Q(F)=r\}|.
$$

The minimum exists because attainable scores are integers between $1$ and $2^k$. An unattained record contributes zero. The panel may depend on $k$. It must be one panel for all input lengths at that $k$. There is no probability, paid budget or efficient choice of a minimizing panel in this definition.

## The result

There exists **one** $c\in\{1,2,\ldots\}\cup\{\infty\}$ such that

$$
h(k)=\min(2^k,c)\qquad\text{for every fixed positive }k .
$$

Moreover, for each panel, **every prescribed set** of up to $h(k)$ words occurs together on some record. The record may depend on the set and panel. The consequences are as follows.

* If for arbitrarily large $t$ there is any fixed width $k$ at which every panel leaves at least $t$ distinct words on some record, **every panel at every fixed prefix width leaves a full cube**. The witnesses establishing the premise need not prescribe their words.
* If even one panel avoids a full cube at one width $k$, every other width has a panel limiting ambiguity to at most $2^k-1$ words. The limit is independent of the new width.
* The smallest failure width in prefix bits, if it exists, is the first $k$ with $2^k>c$. In particular there is no profile with slowly growing unbounded ambiguity strictly below full support.

These conclusions concern the stated closure properties. They leave open which values of $c$ are possible for polynomial time. An independent implication of the historical [G00556–57 claim](../PROVENANCE.md) would constrain that question further. This argument does not assume the claim.

## Why this works for formulas

Start with a formula $F(x,z)$ at prefix width $a$. To change its answer by any fixed function $u:W_a\to W_b$, introduce a new prefix $v$ of width $b$ and move all old variables into the suffix. Copy the old formula and for each word $p$ and each output position $j$ include the clause

$$
(x\ne p)\ \lor\ (v_j=u(p)_j).
$$

The first disjunct is a disjunction of $a$ mismatch literals. Every old satisfying assignment extends in exactly one way, and every new one restricts to an old one. In particular the new prefix is forced to be $u(Y_a(F))$. This is true for many-to-one tables and for arbitrarily many original completions. There are $b\,2^a$ fixed extra clauses. The construction never reads $Y_a(F)$.

[Wrap.lean](Wrap.lean) builds the actual lists of literals with fresh indices. `exactGraph` checks the assignment statement, `image` checks existential extension and `transport` checks the promised answer on the domain including all suffix lengths. Lean indexes positive prefix lengths by their predecessor. Its `Domain a` has prefix length $a+1$.

Now fix a panel $Q$ at width $b$. At width $a$, use one finite panel collecting $Q$ on the transformed formulas for **all** $u:W_a\to W_b$. There are $(2^b)^{2^a}$ such tables, a constant at fixed $a,b$. Closure is by ordinary finite composition of polynomial-time questions on complete inputs. There is no assertion that the transformation has polynomial cost as a function of the prefix widths.

Suppose every width-$a$ panel has a record with $t$ distinct words. Take such words $v_1,\ldots,v_t$ for the combined panel. Given **any** requested list $w_1,\ldots,w_t$ at width $b$, extend $v_i\mapsto w_i$ to a total table $u$. The panel already includes that coordinate. All the corresponding transformed inputs have one common $Q$ record, and their new answers are exactly the requested words. The choice of coordinate in the proof adds nothing to the panel.

Let the set of $t$ guaranteed somewhere be $D$. It is downward closed and contains one. Every $t\in D$ is guaranteed at every width with room for $t$ distinct words. Thus either $D$ is unbounded or it ends at one finite maximum $c$. This proves the formula and the prescribed-set statement. [Cap.lean](Cap.lean) proves `transfer`, `prescribed`, `profile` and `cube_iff`. [Cover.lean](Cover.lean) proves `unbounded_iff` and the finite endpoint `top`.

For the infinite multiplicity version, add singleton questions excluding all formulas below any length bound. When at least two distinct words are required, no such singleton can be present on a common record. Forget the singleton questions and apply [cofinality](../Uniform.lean) on the finite original range. For a single specified word there are infinitely many formulas using fresh tautologies. In each case some fixed record works at unbounded lengths. This argument does not force all witnesses to have equal length.

## Exact cost in number of records

Let $q=2^k$ and $t=h(k)$. For a requested ambiguity limit $t\le r\le q$, define $C(q,r,t)$ as the fewest blocks of size $r$ covering every $t$-subset of the $q$ words. Then the minimum number of attained records at this ambiguity limit is exactly $C(q,r,t)$.

* Necessity follows by enlarging each record's answer support to an $r$-set. These sets must cover every prescribed $t$-set.
* For attainability choose a minimizing panel for $t$. Every one of its finitely many answer supports fits in some covering block. Postprocess the record into the index of one such block. The table is fixed and finite, so its output bits are polynomial-time questions. No method for finding that table uniformly from panel descriptions is claimed.

[`realization`](Cover.lean) proves both directions for an arbitrary indexed family of allowed blocks. Its formulation covers all lists of length $t$, including repetitions. This is equivalent to covering $t$-subsets when $q\ge t$. Counting and encoding the attained indices are by hand. At $r=t$ exactly $\binom qt$ records are necessary. At $r=q-1$, when $t<q$, exactly $t+1$ records suffice and are necessary. Indeed any $t$ omitted labels can all be included in a prescribed $t$-set, while $t+1$ distinct omissions suffice. The minimum bit width in that case is $\lceil\log_2(t+1)\rceil$.

## Scope of the machine check

The Lean parameter `Family` explicitly separates three facts. `Closed` allows the finite combined pullback, `Constant` supplies the trivial panel, and `Lookup` allows fixed finite postprocessing. The source-level polynomial-time justification above is by hand. The Lean results apply to every class satisfying the cited premises. No closure is imposed on the Obelisk dynamics. The [one-bit machine replay](../standard/README.md) does not prove these encoding facts for a Turing machine on this CNF type.

The abstract [omission model](../GAP.md) lacks the closure used here. It cannot by itself disprove this transfer. The conditional milestone would be to prove that $D$ is unbounded for the full class of polynomial-time questions. Neither the finite checks nor the growth of paid cost on specially chosen panels establish that fact.
