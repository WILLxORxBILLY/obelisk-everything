# Sharp acquisition law for an elementary directed write

## 1. What is forced

Let G be any finite alternating binary matrix of rank r, and let $G_{ax}=1$. Occupy each address once. Admit idle and every ordered effective positive transvection, with no other operation in this window. The input G and requested pair are fixed. The query is whether **this** directed write occurred. Observe affine linear functionals of the resulting Gram matrix, at unit cost each, including comparisons against fused live operands. A query may use a fixed XOR of precomputed bits to normalize the entry. An arbitrary decoder is allowed.

**Theorem.** The query is determined by the entire post-Gram matrix iff

1. row a is different from every other row, and
2. a has at least three hot neighbours, including x.

Whenever determined, no more than $k=\max(2,r-1)$ linear readings suffice. Two readings and one binary product are always necessary. For each possible positive rank r there is a roster where **k readings and $k-1$ paid binary products are necessary and sufficient**, in the respective linear-query and affine-plus-AND fixed-circuit models. The upper construction uses only comparisons of x against single roles or sums of two. All auxiliary choices are computed from the input table.

### Endpoint criterion

The changed off-diagonal entries are the star about x with leaves $N(a)\setminus\{x\}$. At degree one this is empty. At degree two writing the same actor into the other neighbour gives the same single edge. A twin of a gives the same star. Conversely, at least two changed edges uniquely locate their common endpoint x. Restoring the known hot coordinate at x to the leaf indicator recovers the full actor row. Distinctness now suffices. The [parity lemma](Edges.md) rules out one affine reading. An affine decoder of all raw entries is itself one affine reading, so at least one `change` is necessary too.

### Constructive compression, including duplicate spectator profiles

Regard the columns $c_j=G_{\bullet j}$ as vectors. Begin with $c_x$, whose value at any actor hot to x is already known to be one. Write $P=N(a)\setminus\{x\}$.

For $r\ge4$, choose up to two columns from P extending $c_x$ independently. If there are fewer than two, take any unused address p of P and a column $c_z$ outside the span so far and use $c_p+c_z$ instead. Repeat until two are chosen. In this case the span already contains every column from P, and still does after the extension. Thus z is cold to a. The two resulting sums are on disjoint addresses, avoid x, and both evaluate to one at a. They are independent modulo $c_x$. Extend these three columns to a basis of the column space with original columns. Use all but $c_x$ as comparison operands against x. The number is $r-1$.

If $r=2$ take two distinct addresses in P, including one with column different from $c_x$ if possible. Otherwise add address a to the second sum. This is allowed because $c_a$ is independent of $c_x$ by the positive pair. Again the first two comparisons are disjoint, avoid x, and evaluate to one at a, while together with $c_x$ they span. Confusing distinct *addresses* with independent *columns* would break this argument.

For a write into x the vector of reading changes consists of the chosen column values at the acting address. Together with the fixed hot bit these determine its entire row. For a write elsewhere at most one of the first two readings changes, by disjointness. Thus the requested vector of changes is attained exactly for the desired write. Normalize individual bits by constants and AND the k matches. This uses $k-1$ paid `change` nodes. Binary elimination gives a polynomial construction using at most cubic work in the roster size with elementary bit operations. The construction is an upper bound on each instance. It need not minimize that instance.

## 2. What was supplied

This tests one elementary address change. A multi-step explanation, an unseen copy, a sign-only event and a genuine stationary response are different tasks. There is no reconstruction of the actual wire from G. Linear readings are counted after specifying the input roster. Counting individual raw taps instead of fused operands changes the price.

## 3. Matching lower bounds

Take all nonzero vectors of a nondegenerate alternating r-space, $r\ge4$. All profiles are distinct and each degree is $2^{r-1}$. Restrict to proposals writing x. The candidate actors form the affine hyperplane $B(i,x)=1$ of dimension $r-1$. Every affine Gram test on the result is affine in i by the star formula. Fewer than $r-1$ equations leave a positive-dimensional fibre through a. This lower bound also applies to adaptive linear queries by following the true answer path.

On the same hyperplane the Boolean desired predicate is a point indicator, of multilinear degree $r-1$ in independent coordinates. The product of its matching literals gives that degree and the top coefficient is one. A fixed XOR/AND circuit with m binary ANDs has degree at most $m+1$. To see this, start from the affine output in the original inputs and gate variables and eliminate AND variables in reverse order. Each monomial contains a gate variable at most once by Boolean idempotence. Substituting its product of two affine forms raises degree by at most one. The restricted Gram inputs are affine, so $m\ge r-2$. For rank two use one actor and three copies of its hot partner. The requested actor is unique and its degree is three, so the parity lower bounds are sharp there.

[rank.py](rank.py) checks every alternating table of size five (10,240 ordered hot requests including repetitions of profiles), plus the fully occupied ranks 4,6,8. The extra Core frames restrict those full families to proposals into x, using coordinates on the affine hyperplane chosen to put a at the all-ones point. They return unique minimum supports of 3,5,7 respectively. Linear algebra supplies the lower bound over all other affine probes.

## 4. Next irreducible reduction

The two readings in the original E/U instance are especially cheap. The all-size theorem explains when even the uncompressed edge is identifiable. The [long-window dichotomy](Isolation.md) explains why paying the full rank bound cannot replace actual elementary granularity.
