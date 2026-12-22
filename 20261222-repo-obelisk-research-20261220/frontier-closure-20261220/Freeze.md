# B03a | A stronger distance exponent

**New derivation during review.** For each fixed $0<\eta<1$ there are positive CSS families on $n$ qubits with $k=\Theta_\eta(\sqrt{\log n})$, every logical linear reversible map realized by a physical permutation, check weight and total qubit degree at most eight, and $d=\Omega_\eta(n^{1-\eta})$. This gives neither linear distance nor a single family with exponent tending to one at a fixed positive coefficient of $\sqrt{\log n}$.

Use [Panteleev–Kalachev, Theorem 1](https://arxiv.org/pdf/2012.04068#page=2) and [Hsieh–Li–Lin v2, Theorem 5.1](https://arxiv.org/html/2510.09601v2#S5). For the first input only its parameters and CSS realization matter. Credit [Williamson and Yoder, Lemmas 1–2](https://arxiv.org/abs/2410.02213) and [parallel surgery](https://arxiv.org/abs/2503.05003) for gauging. A static code suffices.

## Fixing logicals with polylogarithmic overhead

Start with constant check weight and total qubit degree, length $m$, $K=\Theta(\log m)$ encoded qubits and distance $D=\Omega(m/\log m)$. Write $U,V$ for X and Z row spaces. Choose supports $s_i$ of $K-1$ independent classes in $V^\perp/U$. They may overlap. Assign each support a hypercube of dimension $r_i=\lceil\log_2|s_i|\rceil$, placing its sites at distinct vertices, with padding. Each edge is a new qubit. Let $T_i$ send vertex sets to their data subsets ignoring padding, and $\delta_i$ be the binary cut map.

* Retain old X checks. For each vertex $v$ add the X star $(T_i v,\delta_i v)$.
* Add Z checks on all squares. For each old Z generator $z$, in every cube pair its even number of incident support vertices and extend $z$ by the mod-two sum $p_i(z)$ of paths joining pairs. Then $\delta_i^T p_i(z)=T_i^T z$.

Stars pair trivially with cycles and their two contributions against extended Z generators cancel. Old checks still commute. Squares span the cycle space since coordinate steps in a closed walk can be commuted by adding squares and identical steps then cancel in pairs.

**Dimension.** On $v_i$ vertices and $e_i$ edges, stars contribute $v_i-1$ independent cuts plus the independent old logical $s_i$ from their sum. Relations must be constant separately in each cube. The Z rank gain is precisely $e_i-v_i+1$ per cube. Every relation among old generators maps into cycles, and projection back to data recovers their full rank. The net gain in stabilizer rank is $\sum_i(e_i+1)$ on $\sum_i e_i$ new qubits, leaving one encoded qubit.

**Distance.** In an X normalizer every edge part is orthogonal to the cycle space, hence is a cut. Use its smaller vertex side. The bound $|\delta A|\ge\min(|A|,2^r-|A|)$ follows by induction, splitting into halves of size $h$ with occupancies $a\le b$. The inter-half contribution is at least $b-a$, and adding $\min(a,h-a)+\min(b,h-b)$ suffices. Stars therefore clear all edge parts without increasing weight. What remains is an old X normalizer, nontrivial in the old code if it was nontrivial in the new. For a Z normalizer, projection to data commutes with old X. If that projection lies in $V$, subtract the corresponding extended Z rows. The remaining edge parts have zero boundaries by the stars, hence are sums of squares. Both distances are at least $D$.

**Sparsity.** There are $O(m\log^2 m)$ qubits. Within each cube the pairs over all old Z generators form a multigraph of bounded maximum degree by old incidence. Greedy coloring gives a constant number of matchings. Orient each matching and extend the injection to a permutation of the vertices.

Every permutation on an $r$-cube routes in $2r-1$ coordinate stages of disjoint swaps or stays. For $r=1$ this is immediate. Group input and output vertices into pairs differing in the first bit. Join input pairs to output pairs by the requested packets. This bipartite graph is two-regular, so alternate two colors on each even cycle, including double edges. An initial first-bit swap stage puts each color into its own half and a final stage delivers them to the correct outputs. Between these stages route the two permutations recursively in parallel with the same coordinate schedule. Taking just the designated paths gives length and edge congestion $O(r)$ per matching. Reduce repeated edges modulo two. Each Z row has weight $O(\log^2 m)$ across all cubes. Data degree is $O(\log m)$ and each edge meets two stars, $r-1$ squares and $O(r)$ routed extensions.

## Return to constant weight, then introduce permutations

Apply the Hsieh–Li–Lin CSS construction with weight and incidence upper bound $w=O(\log^2 m)$. It gives length $s=O(m\log^6 m\log\log m)$, distance at least $\Omega(D)$ even discarding its amplification, check weight five or less and degree six or less. Thus $\log s\sim\log m$. No inner symmetry needs to survive. Alternatively, use [the disjoint-block construction](HLL.md) for constant overhead before the same weight normalization.

Choose $k=\lfloor\sqrt{2\alpha\log_2 m}\rfloor$ for fixed $0<\alpha<\eta/(1-\eta)$. The classical factor in [the product proof](B03a.md) has $Q=2^{k^2/2+O(k)}=m^{\alpha+o(1)}$ and $M=O(Q)$. Removing any inner qubits unused by Z preserves distance and leaves length $\Omega(D)$. The product length is between $\Omega(QD)$ and $O(Qs)$, hence $\log_2 n=(1+\alpha+o(1))\log_2 m$. Both product distances $(D_{\rm flag}d_X,d_Z)$ are $\Omega(m/\log m)$. Since $(1+\alpha)(1-\eta)<1$, this proves the stated exponent with $k/\sqrt{\log_2 n}\to\sqrt{2\alpha/(1+\alpha)}$. Equivalently, at any fixed limiting coefficient $0<c<\sqrt2$ we get every fixed distance exponent below $1-c^2/2$.

**Controls.** [Checker](cubecheck.py) and [output](cubecheck.txt) use three Steane blocks, add cubes on overlapping logicals, then repeat one constraint. Columns give imposed count, length, X and Z ranks, encoded count and sector distances searched through weight three. Counts $3,2,1,1$ show why independence matters. Routing is proved above, independent of these tests.

## What this resolves in Problem 6.2

A shorter proof already gives a sharp leading coefficient at the growth threshold. Use the $L$-qubit span of the all-plus and all-minus strings, with $L-1$ independent X pair checks on a path and no Z checks. Its X and Z distances are $1,L$. In the original product, every check weight and degree is at most five. Its exact length and distance are $QL+M(L-1)$ and $\min(D_{\rm flag},L)$. Take $L=2^k$. Then $d=2^k$ for large $k$ and
$$\log_2 n=\tfrac12 k^2+O(k).$$
By [Mao–Sun–Zhang Lemmas 5.6 and 5.7](https://arxiv.org/html/2609.16542v1#S5), every CSS family with the same fixed weight budget and $d>5$ has $\log_2 n\ge k^2/2-O(k)$. Thus the leading coefficient $1/2$ is sharp already at weight five with growing distance. This follows from the local path construction. Do not present this specialization as an independent fourth paper.

For a target distance $D_0\ge2$, the [cyclic-block construction](HLL.md) takes an even side length $s$ with $s^2$ a sufficiently large constant multiple of $D_0$ up to rounding. The subroutine before weight reduction has length $O(D_0\log(2D_0))$ and distance at least a constant times $s^2$. The fixed-weight reduction incurs constant factors. Choose that multiple to give both distances at least $D_0$. This supplies the joint upper bound
$$n_{8}(k,D_0)\le C Q(k)D_0\log(2D_0),\qquad k\ge3,$$
where the left side is minimum length with both budgets eight. There is no matching product lower bound here. The stronger uniform estimate uses the disjoint-fiber analysis. The first proof of the exponent avoids it.

**Machine checks.** The [full product test](flag.py) verifies both row counts, both ranks, commutation and all $168$ actions on the seven nonzero classes at $k=3$ [with and without the degree reduction](flag.txt). The [torus check](torus.py) verifies the face ranks and incidence bounds at nine sizes and both check types simultaneously at three sizes [in this run](torus.txt). These are example and implementation checks, separate from the existence proof.
