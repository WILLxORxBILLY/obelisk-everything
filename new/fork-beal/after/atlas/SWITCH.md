# One fixed output bit must support every triangular size

[CNF promise](../Promise.lean) · [Earlier list criterion](../LISTS.md) · [Order and cost](ORDER.md) · [Synthetic countermodel](history/README.md)

## 7. A stronger dichotomy on actual one-bit formulas

Let $D$ be any fixed polynomial-time panel with $w$ output bits on $m$ independently supplied one-bit promised formulas. The formulas can have different lengths and suffix sizes. Assume every polynomial-time finite **unary** panel leaves both labels possible together somewhere. If $D$ has no full record, then there are

* one fixed list position $a$ and one fixed output bit $p$,
* pairs $x_i,x'_i$ of actual one-bit promised formulas with opposite answers,
* contexts $z_j$ of the remaining positions,

such that for every $i,j\ge0$

$$
 D_p(z_j[a:=x_i])\oplus D_p(z_j[a:=x'_i])=[i\le j].
$$

This holds for the **same bit and position at every size**. It requires neither optimality nor an a priori bound on ambiguity. For a repeated tuple panel, choose the indexing of the raw transcript bits once and for all. The one bit is then one Boolean output of one fixed tuple invocation. The altered list entry may occupy multiple slots in that tuple. It cannot occupy all slots, since the difference varies with context.

Consequently, under the unary ambiguity premise, **any** fixed repeated tuple panel with a global bound $C$ has this property as soon as $2^m>C$. Even a panel without a cap must have it if it misses a full cube at just one list length. If the minimum finite cap is $c>1$, the unary premise follows from the [profile](../CAP.md). If $c=1$, a minimizing one-bit panel already determines the bit and the premise fails.

## 8. Proof and quantitative consequences

1. Choose pairs $X_i(0),X_i(1)$ successively. At step $i$, include the sections of $D$ varying one position and filling all other positions with arbitrary earlier formulas. This is a finite panel of ordinary polynomial-time questions on one new input. The unary premise supplies both labels with identical replies. This forces invisibility of the most recent choice against every strictly earlier context. At step zero with no old context the argument uses the empty observation.
2. Color each increasing $m$-tuple of levels by the **entire table** of $D$ on the $2^m$ choices of variants at those levels. The number of colors is at most $2^{w2^m}$, a constant for this fixed panel and length. Infinite Ramsey gives one subsequence on which the color is a single table $f$. A constant $f$ would give the full cube. Since the word cube is connected by single-coordinate flips, some edge of $f$ changes some bit $p$ when only coordinate $a$ changes.
3. Keep positions before $a$ at fixed low levels. For the changed position take a spaced sequence of levels $t_i=m+(m+1)i$. For context $j$ place position $k>a$ at $t_j+1+k$, indexing positions from zero. These are indices within the homogeneous subsequence. If $i\le j$ the chosen levels are increasing, so the edge is visible. If $i>j$ all other inputs precede the changed input. Step 1 forces invisibility. This proves the matrix exactly.

[Ramsey.lean](ramsey/Ramsey.lean) proves the infinite tuple lemma in mathlib via a nonprincipal ultrafilter. [Switch.lean](Switch.lean) proves the stage, edge and spacing lemmas. [OneBit.lean](OneBit.lean), `one_bit`, combines them on `Domain 0`. Its hypotheses are `CubeAt A 0`, membership of the finite sections in the observation class, and failure of a full fibre. Section membership for ordinary polynomial time is justified by inserting finitely many fixed encodings. The Lean proof does not identify a polynomial-time enumeration of the constructed sequence.

**How many entries must interact?** If the actual record supports have size at most $C$, every fibre of the homogeneous table $f$ has size at most $C$, since the underlying words really are the independent labels. If $d$ coordinates are inessential, all $2^d$ variants of those coordinates give one output when the others are fixed. Hence at least $m-\lfloor\log_2 C\rfloor$ positions have such an edge, each with its own triangular witness by step 3. They need not all use the same output. For a raw $r$-ary transcript at least $\lceil(m-\lfloor\log_2 C\rfloor)/r\rceil$ distinct calls must witness these positions when this bound is positive.

**Every field.** In the first $N$ rows take differences of the two zero-one responses in any field. The entries below the diagonal are zero and the diagonal entries are $1$ or $-1$. This forces rank at least $N$ on the original response matrix with the $2N$ left choices. In particular a fixed sum of finitely many separated products, or any factorization through finitely many left features with finite ranges, cannot realize the bit on all inputs. This rank deduction and the many-position count are written arguments.

**Cost.** [Messages.exposed](Messages.lean) applies to that single bit as an actual output of the unrestricted shared bank on these independent slots. Restrict the output indexing to that bit, or just use its two-column comparison in the proof. Producing it requires $2^{2s}\ge N$. If the only requirement is to supply a free decoder with $w'$ bits, [Messages.price](Messages.lean) gives $2^{2s+w'}\ge N$ instead.

**Boundary.** The hypotheses imply a combinatorial order inside a fixed observation. There is no quantitative relation between the witness index and the bit length of its formula. The order matrix alone is easy to realize on ordered integers. It cannot contradict polynomial time. A class with no such matrices for any question would give a conditional obstruction, but imposing that restriction on the original problem would add an assumption.
