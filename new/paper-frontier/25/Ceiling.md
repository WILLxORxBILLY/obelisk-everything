# Reducing the entire maximum to one graph

## A dimension bound independent of odd girth

Use [the signed loop problem](../17/Growth.md#contract-and-result). All coordinates are binary. Let $\Gamma$ be the comparison matrix, $R$ its radical, $h$ the initial guard and $U=\operatorname{im}\Gamma+\langle h\rangle$. Each normalized actor costs one call. A loop fixes every reachable mask. Its sign column records the sign on each such mask. $B(d)$ maximizes the smallest length sufficient to span the loop sign columns over tables fitting dimension $d$. It prices neither a complete generating list nor physical access to a sign.

**Theorem.** For a connected nonbipartite $n$-actor table containing the six-root core of [Checkpoint 17](../17/Growth.md#getting-a-six-direction-core), universal identities of length at most $n(n+1)$ already span every zero-constant guard quadratic of trace zero, before restriction to any live set.

Take a shortest odd cycle $C$ of length $l$ with nonradical indicator. Such a choice **among shortest cycles** follows from the [false-twin argument](../17/Growth.md#saturation-by-one-odd-cycle). If all shortest indicators were radical, each exterior contact would replace a middle vertex, preserving length and hence radicality. The resulting twins give a token table, impossible for a core. In particular some exterior actor $j$ touches an odd number of members of $C$. Write $S=\sum_{i\in C}y_i$. The complementary path squares give the signs
$$
 f_i=y_i(S+y_i)
$$
at cost $4l-4$. Their only dependence is their sum, by looking at each off-diagonal monomial. Now conjugate them all by $j$. The substitution sends $y_i$ to $y_i+\Gamma_{ij}y_j$ and $S$ to $S+y_j$. The changes are precisely
$$
 y_j(y_i+\Gamma_{ij} S).
$$
The map on the coefficient space of the cycle is identity plus rank one, with kernel the constant line by odd contact. Thus this single conjugation layer adds **another $l-1$ independent signs** outside the first span.

Put $m=n(n+1)/2$. From this space grow by all simple conjugations. Stabilization gives the entire trace hyperplane by [orbit saturation and its annihilator](../17/Growth.md#why-the-annihilator-has-dimension-one), since we included the original nonradical seed. Every strict growth step adds at least one dimension at price two. Total price is at most
$$
 4l-2+2[m-1-2(l-1)]=2m .
$$
This removes the cycle length from the upper price in every order. A transported basis suffices. We never charge concatenations to implement its formal span.

## Covering the orders

Components separate and bipartite comparisons have no sign cost. The bill for an order $n$ graph of rank $s$ is $2n-s$. This is even. [Dimension ten](../17/Ten.md) therefore covers all smaller bills, including every connected active case of order at most six. At bill twelve the possibilities in increasing order are $n=7,\ldots,12$ with ranks $2,4,6,8,10,12$.

For orders seven through ten, [short.cpp](short.cpp) uses the [restriction audit](../17/Ten.md#the-restriction-audit) with radical dimension up to five. Generate all connected graph6 records by nauty geng. The histograms [7](short7.txt), [8](short8.txt), [9](short9.txt), [10](short10.txt) count eligible nonbipartite graphs through bill twelve by universal dimension and maximum price. Only the new bill needs the residual tests.

The cycle signs and their conjugates span a space $W$. In the program conjugated decomposable products are entered as differences from the transported parent when needed. For a parent $y_i(v\cdot y)$ the change along $j$ is $y_j$ times $[\Gamma_{ij}v+B(j,v)e_i+\Gamma_{ij}B(j,v)e_j]\cdot y$. Breadth by price lets dependent products be omitted. For each radical restriction of $h$, evaluate $W$ on a basis of $U$ and all pair sums. For every invisible guard in $U$ directly check that no reachable path assigns conflicting signs to the same mask. This certifies a vanishing evaluation on every loop, since a loop kills all of $U$. Subtract the ranks of restricted $W$ and the independent blind evaluations from $\dim U(\dim U+1)/2$.

At loss one, if trace is independent of these vanishing evaluations, test every symmetric residual $X$ on $R\cap h^\perp$ under
$$
 X Q=\operatorname{diag}X,\qquad T(f)=q(\operatorname{diag}X).
$$
Here $q$ counts induced edges mod two and $Q$ adds weight parity. [Derivation](../17/Growth.md#algebra-of-residuals). If no trace one is possible, $W$ suffices. [fill.cpp](fill.cpp) consumes the remaining records. It verifies the entire residual of each supplementary word. At larger loss it certifies universal completeness against blind guards on the whole domain and realizes each alternating residual basis pair by a doubled four-root word. At rank four use the [six-refinement parity exclusion or six roots](../17/Ten.md#exceptional-checks). The parity exclusion uses $Q\ne0$ on the allowed radical and $q=0$ on its $Q$-kernel. At higher rank use seven commuting roots or shared pair lifts, with the 90-root exception proved below. Every accepted supplementary price is at most 159. See the [eight](fill8.txt), [nine](fill9.txt) and [ten](fill10.txt) records.

## Eleven and twelve actors

For core tables the new bound is 132 or 156. A loop residual is symmetric on the allowed radical. Thus at order twelve it vanishes. At eleven the only possible missing trace requires the radical generator $r$ to have $q(r)=Q(r)=1$ and $r\cdot h=0$. We can build $rr^t$ independently of $h$ in the positive cases.

Check the token alternative separately. For a connected token multigraph on $p$ vertices the edge incidence spans the even subspace. Its dot product has rank $p-1$ for odd $p$ and $p-2$ for even $p$. Hence at eleven actors use a twelve-token tree or an eleven-token unicyclic graph, including a tree with one doubled edge. At twelve use a thirteen-token tree. [tokens.py](tokens.py) takes incidence dot products, so parallel copies have zero mutual comparison. [token.cpp](token.cpp) repeats the restriction audit in 128 bits. [Order 11](token11.txt) has one leftover, [the cycle](cycle.txt), already covered by [Checkpoint 20](../20/Twelve.md#the-sparse-upper-certificate). In that case $Q(r)=0$, hence every residual vanishes. Ten independent universal signs and 56 independent blind evaluations on the whole space exhaust the 66 coefficients as checked there. [Order 12](token12.txt) has none. The last two inputs at twelve are additional eleven-cycle controls. No token graph is assumed to be a core.

## Trace search without testing a billion full orbits

[The sparse audit](../20/Twelve.md#the-sparse-upper-certificate) covers 468,239 connected graphs through fifteen edges. For 16–55 edges [dense.cpp](dense.cpp) ran on both disjoint residue classes of geng, with the following [combined counts](inventory.txt).

| Stage | Count |
|---|---:|
| Connected dense | 1,006,232,326 |
| Rank ten | 824,085,396 |
| Both trace tests | 191,021,528 |
| Short explicit conjugations | 187,200,830 |
| Full orbit fallback | 3,820,698 |
| Fallback above 159 | 104 |

The fast test picks three pairwise orthogonal distinct axes $x,y,z$. The radical has even weight at least four, since two radical twins have zero mutual edge. Thus the axes are independent modulo $r$. Complete the three to seven with $x+y+r,x+z+r,y+z+r,x+y+z$. Their squares sum to $rr^t$ by the affine-flat identity of [Checkpoint 20](../20/Twelve.md#the-search-space). They commute at the level of residual composition. To price a nonsimple direction $v$, maintain $w=\Gamma v$ and move only on a bit $p$ in $w$, updating $v$ and $w$ together. Reaching a unit vector after $t$ steps proves an actual conjugation of cost $2t+1$. Even with deterministic pseudo-random tie-breaking, every acceptance is a path certificate. No estimate from sampling enters. Each successful path has at most thirteen steps. The greedy test requires all four to succeed, giving at most 111 calls. On failure generate the full orbit and recover paths for a seven-root plane. Neither [shard zero](dense0.txt) nor [shard one](dense1.txt) has a partial orbit on fallback.

Run the [pair compiler](../20/pairs.cpp) on the 104 dense and 187 sparse expensive witnesses at budget 165. All dense cases pass. Of five sparse overflows, four are covered by the [previous trees](../20/trees.txt) including Sparse A, the fifth by [another tree](extra.txt) at 157. Rerun the pair compiler at 163 for every remaining 165, including straight lifts. All 87 pass. [Independent Python replay](inventory.py) checks every column on every retained long word and the exact coverage joins. The short paths in the billion-table computation are regenerated by rerunning the census.

Consequently **every table except Sparse A up to relabeling costs at most 163**, in the normalized independent-actor problem. A component isomorphic to A uses the full bill. On A, trace-zero costs at most 132, since it is a core (the full 1,023-root orbit also excludes the token possibilities by counting token pairs and possible cycle fibers). In detail, in a connected token graph transvections project to token swaps. The map to the even subspace has kernel dimension zero or one in these two cases. There are at most twice the number of token pairs in the orbit. The [trace panel and reduction](../21/Fork.md#result) therefore identify the unrestricted dimension-twelve maximum with the single shortest word $m_A$ once $m_A\ge163$. This equality survives any unresolved length on A.

## The token exception and an exact price in arbitrary order

The seven-root-only attempt failed at order ten. The 90-root cases admit an independent solution which also gives a sharp theorem in a different price convention. Consider a connected loopless unicyclic token multigraph on $2m\ge6$ tokens. Count **one conjugated root** as a unit temporarily. Write $\partial$ for edge incidence, $t$ for the cycle and $r$ for a lift of the all-ones token vector. The radical is $\langle r,t\rangle$. On even token vectors, half weight mod two is a quadratic with dot polar form. Its pullback agrees with $Q$ on every edge and hence everywhere. Thus $Q(t)=0$, $Q(r)=m\bmod 2$, $q(t)$ is cycle parity.

**Theorem.** A trace-one loop on an active connected comparison table of this type exists exactly when $m$ and cycle length are odd and the guard kills the whole radical. Then it requires exactly $2m$ conjugated roots.

If $m$ is even, all allowed diagonals vanish. Otherwise write the residual as a symmetric tensor in the ordered basis $r,t$. Its first column is its diagonal by contraction with $Q$, giving entries $(a,b;b,b)$. Each root induces a transposition on the even token differences. The loop must induce identity and the permutation representation there is faithful. Length is even, and so is residual rank. If $a=1$ both choices of $b$ give rank one. Thus the only possible nonzero residual is
$$
 X=rt^t+tr^t+tt^t .
$$
It needs the full radical allowed and has trace $q(t)$. Since $\partial X$ is nonzero in every row, every token must occur. A token touched only once cannot return in an identity permutation. This forces at least $2m$ transpositions.

For sufficiency the two lifts of each token pair are roots. For endpoints of a cycle edge take the edge and its complementary path, then transport the two together by permutations. Transvections fix their difference $t$. Choose a perfect matching, and for each pair emit both lifts $x,x+t$. All these directions are orthogonal. Their squares add to $X$, since the sum of chosen first lifts is $r$ modulo $t$ and $m$ is odd. This refines the [earlier matching construction](../17/Growth.md#the-normal-part-and-its-prices) with the precise trace test and unit-root minimum.

For the audit, $n=10$, rank eight and 90 roots with a possible trace imply this token case. A core would give 510 roots by saturation since $Q$ is nonzero on the radical. Nine tokens would give $Q=0$ there. In [fill.cpp](fill.cpp) the parity test handles exclusions. To price the positive cases in **simple** calls, search five translated pairs. Each pair contributes $xt^t+tx^t+tt^t$. Its composition cross term with the previous pairs is $B(x,\sum x_{\rm prev})tt^t$, which is checked to vanish. The code also replays the complete matrix. It need not insist on all individual cross comparisons vanishing. Thus ten root emissions and the actual simple-call bill remain separate.
