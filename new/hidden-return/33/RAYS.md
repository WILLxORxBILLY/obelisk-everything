# 33.4 · Three exceptional targets

Call $y$ exceptional if for at least one $i$ the actual state $U_i\rho_{G_i y}U_i^*$ differs from $\rho_y$. This counts destinations. The same destination may have several incorrect arrivals. The label $G_i y$ uses the ideal involution only.

**Rigidity theorem.** Suppose at most three targets are exceptional. Outside these targets consider any unitarily equivariant assignment of a ray to each write, for example a simple eigenvalue in sorted spectral order. Assume it is defined throughout that set. If $d\le50$, the good rays either coincide or span 50 dimensions and have precisely the Gram matrix of the normalized blind columns, up to individual phases. In the second case the eight gates are the original carrier action in one common basis, up to scalar phases.

Consequently pure writes cost at least 50 under this condition. The same holds for simple-spectrum writes. Indeed the good spectra are identical by transport. If every sorted eigenray were constant, the density would be constant too, contrary to the independence of the 135 writes. The statement also covers any varying isolated eigenline. Degenerate eigenspaces alone need a separate argument.

**Consequence for slow growth.** For pure writes $\dim\mathcal D_1\le1$ implies the three-target hypothesis. If nonzero, the common generator $Z$ is a difference of distinct unit-trace rank-one projectors, so has rank two. Every exceptional write and corresponding actual arrival is supported on its two-plane. There are only four real Hermitian directions there. The one-step tests annihilate $Z$ when the remaining budget is five. Their image on the exceptional writes therefore has rank at most three. Any four columns of $F_5$ are independent, as checked below. Thus at most three targets can be exceptional.

Here $F_5$ means the complete score stack with five turns remaining. Its null space has dimension four. The saved basis of [32.5](../32/data/balance.json) repeats each of nine distinct nonzero coordinate patterns four times. Deleting any one pattern still leaves rank four. Hence a nonzero null vector has at least eight nonzero entries. This argument uses actual future distinguishability, beyond mere counting of plane coordinates.

<!-- page -->

## 33.5 · Transport without inverse access

Pad the exceptional set to three sites $S$. On an unordered pair or triple apply one common ideal letter. Allow the edge if either the old tuple or the new tuple misses $S$ entirely. In the second case all arrivals are exact. In the first case the reverse comparison of tuples is exact using the same letter. Equality of invariants is symmetric, so the proof can traverse this undirected edge. No physical inverse and no service with a longer deadline are invoked. To avoid needing a ray assignment at bad sites, one may transport the **densities** themselves along these paths. Endpoints are unitarily equivalent as tuples, allowing a permutation of slots.

For each $S$ the following finite lemma holds.

* All good unordered pairs are connected separately for each comparison bit.
* All good triples are connected separately for each of five types. Four independent types count the hitting pairs, zero through three. The dependent type has XOR zero, necessarily with zero hits.
* In each triple component there is a closed walk inducing an odd permutation.

[holes.cpp](checks/holes.cpp) is an exhaustive proof. Sort the sites, retaining the parity of the sorting permutation on each edge. A conflicting parity on reaching an already visited vertex certifies an odd closed walk. A pair uses a duplicated larger coordinate in storage, with no orientation test. There are 9,045 pair and 400,995 triple vertices. Only good vertices start searches. A visited neighbor used to certify an odd walk is tested from a good vertex, so that edge is legal for the argument. Singleton connectivity follows as well from pairing sites, or directly from good pair transitivity and transitivity of equality of spectra. For the latter, all pairs with the same comparison have the same unordered spectral pair. On a monochromatic triangle the three spectra must agree. Both colors have such triangles and every good point is incident to edges of both colors.

The eight-bit coordinate permutations preserving the comparison graph number 48 by exhaustive enumeration. They preserve charge, relabel the action set and send the exceptional sites along with the edges. Testing the 9,962 lexicographic representatives covers all 400,995 triples of holes. The program checks the two counts and all seven components for every representative.

<!-- page -->

## 33.6 · Recovering phases from triangles

Choose unit vectors $v_x$ on good rays and put $g_{xy}=v_x^*v_y$. The pair result fixes $|g_{xy}|$ by color. The cyclic product $g_{xy}g_{yz}g_{zx}$ is gauge independent. An odd closed walk conjugates it, hence it is real. It is constant within a triple type.

Whenever the edges are nonzero denote the sign of this product by $s_k$ for $k$ hitting pairs and $s_L$ for a dependent line. The product of the four oriented face signs of a tetrahedron is positive, since opposite edge orientations cancel. For each of the types below [geometry.py](geometry.py) constructs four vertex-disjoint witnesses. At least one of each survives three holes.

| Face types | Implication |
|---|---|
| $0,0,0,L$ | $s_L=s_0$ if silent overlaps are nonzero |
| $0,1,1,2$ | $s_2=s_0$ if both colors occur with nonzero overlap |
| $1,1,1,3$ | $s_3=s_1$ under the same condition |

With both colors present divide every edge by its magnitude and by $s_0$ on silent edges, $s_1$ on hits. All triangle products equal one. Gauging along the edges from any base makes all normalized edges one. This proves the two real constants claim in the dense case.

If only one color is nonzero, normalize by the common triangle sign for that color. Choose a base and gauge its neighbors as before. For each nonneighbor $x$, the common neighbors of the base and $x$ are nonempty and induce a connected graph. Thus one phase makes all the corresponding edges at $x$ one by triangular propagation. An edge between two nonneighbors has a common neighbor with the base, finishing the gauge.

The minimum common-neighbor counts for an absent pair are 35 and 32 in the two graphs. Within these sets every nonadjacent pair has at least nine or four common neighbors respectively. A triple with just one present edge has at least 19 or 16 common neighbors. These exact floors survive removal of three sites in the sense needed above. Both colors absent would directly give 132 orthogonal rays.

<!-- page -->

## 33.7 · The rank and the equality case

The good Gram matrix now agrees with the principal restriction of
$$
             M=I+a(J-I-C)+bC
$$
for real $a,b$. No positivity of the full extension is assumed. The eigenvalues of $C$ are $64,4,-8$ on the constants, the visible 84 and the blind 50 respectively. This follows from $C^2=32I+32J-4C$ and the trace. If $1-5a+4b\ne0$, the 84-space contains at least 81 independent vectors zero on the holes that survive with this eigenvalue. This contradicts $d\le50$.

Hence $M$ is a linear combination of the projections onto constants and the blind space. Their combined 51-column basis retains full column rank on the good sites. In fact its projector $(5\cdot108R+4J)/540$ has diagonal $204/540$ and off-diagonals bounded by $24/540$. A principal block on at most six sites has maximum absolute row sum below one. No vector supported there belongs to the projected space. Thus deleting even six rows leaves the basis injective.

The restricted matrix consequently has the full rank of its nonzero coefficients counted with multiplicities, by a left inverse of the restricted basis. Only the constants alone or the blind space alone can fit. Unit diagonal forces $J$ or $135R/50$. In the second case $a=1/10$ and $b=-1/8$. Equality of the good Gram matrices provides one common unitary identification.

For each letter exclude both $S$ and its image. The remaining reference rays span the carrier and all inner products are nonzero. The physical gate agrees with the ideal gate projectively on them. A unitary fixing all those lines has just one phase since different eigenvalues require orthogonal eigenvectors. This proves gate rigidity. Any exceptional site having a good neighbor is then forced to be the reference ray by its outgoing exact transition.

<!-- page -->

## 33.8 · The last possible site

Each site has at least two distinct moving neighbors. Exactly 16 have degree two and both neighbors of each have degree five. Thus with three holes the only site which could escape the preceding recovery must be the center of one of the 16 triples in [geometry.json](data/geometry.json). Its two neighbors are already recovered, and at most one such center is possible. These conclusions concern pure writes at dimension 50.

Suppose a center $x$ still differs, and let $Y$ be its density minus the reference density. An incoming moving command produces $-Y$ as a discrepancy. Every outgoing moving command produces $A_iY$ and every silent one produces $A_iY-Y$. If $\dim\mathcal D_1\le1$, the line of $Y$ must be invariant for every conjugation. Then the range of $Y$ would be a nonzero invariant two-plane of the blind carrier. Its irreducibility from [30.14](../30/WEYL.md) forbids this.

**Sharp conclusion.** For pure preparations of one-step displacement dimension at most one, 50 levels are necessary and sufficient. Equality forces stationary reference rays and the reference gates up to basis and phases. Thus even at 50 an actually nonzero one-dimensional first displacement is impossible for pure writes. The usual stationary construction has displacement zero. This is a classification under an upper bound on displacement, not an assertion that dimension 50 attains a prescribed nonzero displacement.

A trap also gives a useful negative control on the geometric argument. Change just the ray at position 6, keeping the reference gates. All incorrect arrivals target the triple 6, 38, 70, but the incoming ray at 6 need not be its write. This geometrical modification by itself carries no certification of the noisy laws. The last step above genuinely uses the one-dimensional hypothesis.
