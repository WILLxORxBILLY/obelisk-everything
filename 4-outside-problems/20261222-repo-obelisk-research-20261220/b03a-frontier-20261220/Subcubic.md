# The cost of a subcubic classical presentation
**Provenance.** The cubic graph argument was already established in the [earlier path study](../../../open-probs/existence-and-constraints-of-additional-phantom-codes/next/POST.md). This version counts unoriented edges in bipartite graphs. The new uses are the general one-qubit transfer below and the [recovered graph for arbitrary standard weight-five HGP inputs](Five.md).


For every finite connected bipartite graph of maximum degree three with at least one edge and a color-preserving automorphism subgroup $H$ surjecting onto $G=\mathrm{GL}(k,2)$, $k\ge2$, the edge count satisfies
\[
 |E|\ge (k-1) F_k /4,\qquad F_k=\prod_{j=1}^k(2^j-1).
\]
This improves the elementary odd-part bound by a factor of order $k$. No splitting of the surjection is needed.

**Local flags.** The pointwise stabilizer of an edge is a 2-group. Its action on successively larger neighborhoods has successive kernels whose quotients embed in products of groups of permutations of at most two neighbors, since each new vertex has an inward neighbor. The initial two endpoints also each have at most two further neighbors. Color preservation means the setwise stabilizer fixes both endpoints. Its image $P_e$ in $G$ is thus a 2-group fixing some complete flag. Indeed the action on the odd-sized set of $F_k$ flags has a fixed point. Choose such a flag for each edge-orbit representative, and transport equivariantly. Write $U_e$ for the flag stabilizer, a binary unitriangular group of order $2^{k(k-1)/2}$. Put $[U_e:P_e]=2^{a_e}$. Then
\[
 |He|=[H:H_e]\ge [G:P_e]=F_k2^{a_e}.
\]

**Local changes.** For distinct adjacent edges $e,f$, their common stabilizer has index at most two in $H_e$. Its image lies in $U_e\cap U_f$ and has index at most $2^{a_e+1}$ in $U_e$. Two complete flags in a basis simultaneously adapted to them are given by two orders on the basis. To see this, in the double filtration $V_i\cap W_j$ choose complements to the sum of the preceding intersections $V_{i-1}\cap W_j$ and $V_i\cap W_{j-1}$. By induction the chosen pieces in each southwest rectangle sum directly to that intersection, using the overlap $V_{i-1}\cap W_{j-1}$. The one-dimensional increments give one basis vector per row and column. In this basis $U_e\cap U_f$ allows exactly the entries ordered strictly above the diagonal in both orders. Thus $[U_e:U_e\cap U_f]=2^\ell$ where $\ell$ is the inversion count. Sorting by adjacent swaps changes at most one flag dimension per swap. Hence at most $a_e+1$ dimensions change between these edges.

**Counting the dimensions.** Every dimension $1,\ldots,k-1$ changes across some adjacency. Otherwise connectivity of the line graph and equivariance give a proper nonzero subspace fixed by $G$. Every ordered adjacent pair has a translate with first edge an orbit representative. Each representative has at most four neighbors. Hence
\[
 k-1\le 4\sum_{e\in E/H}(a_e+1)\le4\sum_{e\in E/H}2^{a_e}\le4|E|/F_k .
\]

**Application.** Let $B$ have row and column weight at most three, and let permutations of its sites and indexed rows induce full GL on the $k$-dimensional kernel. Only one Tanner component contributes nonzero kernel, since two nonzero summands would have vectors supported on one versus two components, contrary to transitivity. Its action therefore surjects even after factoring out elements acting trivially there. For $k\ge2$ that component has an edge. As $|E|\le3Q$, we have
\[
 Q\ge (k-1)F_k/12.
\]
This proves the complete-flag presentation has optimal order in this model, including the linear factor outside the flag count. It applies to full classical action on an indexed matrix. The invariant graph extracted in [Converse.md](Converse.md) need not be subcubic.

For the one-qubit tensor transfer with this indexed classical symmetry, a single nonzero classical column functional supports a Z logical on at most the inner length $s$. Thus $n\ge Qd$ by [product_bound](Product/Rows.lean). At distance target $D\ge2$, the written one-qubit construction and complete flags yield
\[
 (k-1)F_k D/12\le N_{\rm tensor}\le C k F_k D\log(2D).
\]
Here lengths are **before** any further weight reduction. The upper construction has checks and degree at most eight. For ordinary interval lifts add $n\ge d^2$ and use the replicated construction in [Converse.md](Converse.md) for a matching $\Theta(D\max(D,kF_k))$ law. For arbitrary one-qubit inners the fixed-coefficient exponent is $1-c^2/2$, and in fact the joint log-length gap is only $O(1+\log\log(2D))$. The remaining logarithm would disappear given a linear-distance constant-weight one-qubit supply. This calculation does not imply that supply is necessary for every possible phantom construction.

