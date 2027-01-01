# What an exact reusable total must retain

A context appends fresh actors with their own bits and quotas, with complete cross-hit across the entire combined bank. It then asks for the joint count. The actors are distinguishable. Zero quotas can be removed. No extra cut, diagnostic or identity query is supplied. This is an extension test on the counting problem. New physical actors would require actual comparisons and ports.

**Theorem 1.** Two banks give identical total counts after every such extension iff their two quota multisets agree. For both sign channels one additional bit is necessary and sufficient precisely with two odd quotas of opposite starting types. It specifies their relative order. This is the coarsest record for this binary composition test. Arbitrary insertion among existing labels is a different signed contract.

**Theorem 2.** Even at a fixed total paid length of order $N$, reusable linear summaries of total counts or both channels can require $\exp(\Omega(\sqrt N))$ coordinates. This holds in characteristic zero with negative coefficients allowed and a different linear readout per context. It matches the order of the logarithm in the two-partition construction. A nonlinear record can be far smaller in bits.

## 1 · Turn the gate into an exact experiment

Call the slot types $a,b$ in chronological order. Positive actors request $abab\ldots$, negatives $baba\ldots$, up to their quotas. Only another actor's payment toggles an actor's comparison. Thus we count the shuffles of these streams into the alternating target.

For a bank $X$ of length $d$ requiring $a_X,b_X$ slots, let $C_m(X)$ count injective placements into $(ab)^m$, respecting each actor's type and order. Append $m-a_X$ positive and $m-b_X$ negative labelled singletons. Their joint count is

$$
 (m-a_X)!(m-b_X)!\, C_m(X).
$$

For all sufficiently large $m$ every bank fits. The odd experiment uses $m+1-a_X$ positive and $m-b_X$ negative pads. Equal answers force the same slot imbalance since the two experiments require differences zero and one after padding. If $a_Y=a_X+h,b_Y=b_X+h$, the even experiment on Y has $m+h$ pairs. The padding factorials cancel. The two placement counts have degrees $d$ and $d+2h$ with nonzero leading coefficients, forcing $h=0$.

Indeed fix an order-preserving interleaving with type string $w$. If $v$ adjacent transitions are $ab$, slot pair numbers must increase strictly except at those transitions. Subtracting mandatory increments gives $\binom{m+v}{d}$ choices. Consequently $C_m(X)$ is polynomial of degree $d$ with leading coefficient $c_X=1/\prod_i q_i!$.

## 2 · Two collisions suffice

Write $F_m(X)=m^{-d}C_m(X)$ and extend linearly to formal differences. Write $XY$ for union on disjoint labels. Let $D_J(X)$ count placements **covering** slot set $J$, divided by $m^{d-|J|}$. In particular $D_\varnothing=F_m$. Inclusion-exclusion on shared slots gives the exact identity

$$
 F_m(XY)=\sum_J(-1)^{|J|}m^{-2|J|}D_J(X)D_J(Y).
$$

All $D_J$ are uniformly bounded for fixed banks since after fixing the marked events the others each have at most $m$ choices. Terms above order $r$ sum to $O(m^{-r-1})$ in absolute value.

Assume equivalence and set $f=X-Y$. The padding tests give $F_m(f)=0$. Use a fresh copy of X or Y followed by pads as a second context. By commutativity of unsigned counts

$$
 F_m(f^2)=F_m(XX)-2F_m(XY)+F_m(YY)=0 .
$$

For a marked slot of type $x$ at scaled pair index $t=j/m$, let $G_x(t)$ denote the leading value of $D_J$. For two marks at $s<t$ use $H_{xy}(s,t)$. Assign marks to distinct events of the correct types. A stretch of $r$ events of one actor between prescribed times at distance $u$ contributes $u^r/r!$. Include the stretches to zero and one, multiply over actors and sum over assignments respecting order. The error in these normalized values is uniformly $O(1/m)$ by binomial counting on each stretch with endpoints displaced by at most one pair. Coincidences between freely placed actors or with fixed slots cost one free index. Two marks in the same pair contribute only $O(m)$ bounded summands and can be omitted in the limiting two-mark sum.

Multiply the collision identity for $f^2$ by $m$. Its limit is minus the sum of integrals of the squared differences of the two first variations $G$. Hence they agree by continuity. Each one-mark difference is now uniformly $O(1/m)$ so its entire squared term contributes $O(m^{-3})$. Multiply instead by $m^2$. The limit is the sum of integrals of the four squared differences of $H$ over $0<s<t<1$. Thus they agree too. These limits extract polynomial coefficients without a probability law on histories.

## 3 · Recover every quota

Give the marks $a,b$ weights $1,-1$ respectively. Divide the one-mark contrast by $c_X$. A length $q$ actor of initial sign $\sigma$ (positive $1$, negative $-1$) contributes

$$
 \sigma g_q(t),\qquad g_q(t)=q(1-2t)^{q-1}.
$$

Sum over the number of earlier occurrences with the binomial theorem. Distinct degrees recover the **difference** of multiplicities at each length.

Take the type contrast at both slots for the two-mark term, divide by $c_X$ and subtract the product of normalized first contrasts. Contributions from distinct actors cancel. Within one actor the marked signs multiply to minus one times the alternating sign of the intervening events. Summing the numbers of earlier, intervening and later events gives

$$
 h_q(s,t)=-q(q-1)(1-2(t-s))^{q-2}-g_q(s)g_q(t),
$$

omitting the first term at $q=1$. The strictly increasing top degrees $2q-2$ force the **sum** at each length. Together these recover both partitions. Sufficiency follows by relabelling.

For a finite separator on banks of the same length $d$ and slot counts, try no extra bank, X and Y, each with pads at $m=2d+1,\ldots,4d+1$. If all agreed the polynomials of degree at most $2d$ would agree identically. For unequal sizes at most $D$ test odd and even padding for the first bank at $m=2D+1,\ldots,3D+1$ to force imbalance and degree equality. This costs polynomially many **count inquiries** of linear paid length, each still requiring its own evaluation.

Apply the [three-hit cancellation formula](../../blueprint-symbolic/lean/COUNT.md) to the whole appended bank. With more than two original odd labels the difference stays zero, as it does with two like odd starts. A sole original odd label always precedes additions. With none, only additions can provide odd labels. With two opposite odd starts their relative order is necessary already without extension, and suffices for every extension. No sign for a whole permutation is needed here. A physical undo service would need a different record.

## 4 · A rank obstruction for every separated linear compiler

A linear service represents a left bank by a vector and reads its total against each right bank by a context-dependent linear functional. Product decompositions $\sum_{i=1}^r A_i(X)B_i(Y)$ are equivalent. A lower bound persists under signed coefficients, nonuniform preprocessing and arbitrarily expensive individual features.

Use one positive actor $W_j$ of length $2j$ for each $1\le j\le N$. For a partition $\lambda$ let $X_\lambda$ be the product of the corresponding actors, always on distinct labels. Include the empty partition and all sizes up to $N$. Consider the square matrix with entries $F_m(X_\lambda X_\mu)$.

**Full rank for sufficiently large $m$.** Apply the invertible triangular change of basis on both sides replacing each occurrence of $W_j$ by $\sqrt m(W_j-F_m(W_j)\,1)$, where $1$ is the empty bank. For $r$ such factors the transformed entry is the centered disjoint-placement sum times $m^{r/2}$. To evaluate its limit, allow placements of the $r$ actors independently and expand the requirement that assigned slots be disjoint by inclusion-exclusion on pairs of events from different actors of the same type. The subtracted terms cancel exactly those graphs with any isolated actor. Specifically each untouched actor can appear independently with value $F_m(W_j)$ or through the subtracted constant.

In a nonzero intersection each class of $b\ge2$ equated events draws from $b$ distinct actors, and costs $b-1$ free slot indices. Its normalized weight is at most $O(m^{-(b-1)})$. To cover all actors requires total cost at least $r/2$, since $b-1\ge b/2$. Equality requires disjoint pairs covering each actor exactly once. Every other configuration vanishes in the limit, including triples equated to one slot. The number of possible event graphs is finite for fixed $N$.

The leading contribution of each matched pair of actors $i,j$ is

$$
 -K_{ij}=-\int_0^1\sum_{x=a,b} G_x^{W_i}(t)G_x^{W_j}(t)\,dt.
$$

This is the one-collision calculation of §2. Independent pairs multiply. The matrix $K$ is positive definite because the contrast polynomials for these lengths are independent.

The limit therefore pairs monomials by summing products of $-K$ over every perfect matching of their combined factors. Odd totals give zero. Here is a purely algebraic nonsingularity proof. Within each monomial independently sum over all partial internal matchings, deleting the matched factors and multiplying by $+K$ for each such edge. This is triangular with diagonal one. In the transformed pairing any internal edge cancels between deletion and final pairing. Only matchings from one side to the other survive. Blocks of different numbers of factors are orthogonal. At degree $r$ the remaining form is $(-1)^r r!$ times the Gram form of symmetric tensors for the positive definite matrix $K$. Distinct monomials are independent in the symmetric tensor basis and the sign is fixed throughout the block. This proves nonsingularity on the weighted-degree truncation. A nonzero limiting determinant stays nonzero for all sufficiently large $m$.

**Finite paid length.** Restrict to left partitions of exactly $N$. They are independent as row functions of the right partition and $m$. Strip off the nonzero normalizations in each column, now independent of the row. For each fixed right partition of size $u\le N$, the entries $C_m(X_\lambda X_\mu)$ are polynomials of degree at most $4N$. If a row relation held simultaneously at $m=3N,\ldots,7N$ it would hold identically, contradicting large-$m$ independence. Realize the columns by putting $m-N-u$ singletons of each type on the right, which scales each column by its nonzero factorials. Thus the combined matrix has row rank $p(N)$, and some **single** total paid length $2m\le14N$ has rank at least $p(N)/(4N+1)$. Every such experiment includes at least $N$ actors of both types. If even the left bank must include both types, move $N$ fixed singletons of each type to every left bank, which does not change the total.

The classical partition asymptotic gives $\log p(N)\sim\pi\sqrt{2N/3}$. The opposite order bound uses a coordinate per pair of partitions of total at most $14N$ and, if requested, the one-bit refinement. By [Sharp](Sharp.md) this takes $\exp(O(\sqrt N))$ coordinates. This prices the explicit linear interface. A single nonlinear algorithm may read both banks together. Matrix rank alone supplies no hardness theorem for such an algorithm.

For deterministic records the two-partition result is sharper. At paid budget $L$ there are exactly $\sum_{s\le L}p_2(s)$ unsigned extension classes against arbitrary future contexts. The fixed-length information requirement is $(2\pi/\sqrt3+o(1))\sqrt L/\log 2$ bits. A partition rank encodes this record with polynomial work in $L$ by tabulating numbers of partitions of each weight with parts bounded by each possible maximum (split on using that maximum), then ranking each half and combining by their weights. The extra sign bit is sufficient. This is a storage law. Reading out exact counts still incurs computation.
