# The shape of a record depends on the permitted closure

## A literal realization of the December 11 information geometry

The [earlier Fisher calculation](/Users/will/.codex/visualizations/2026/12/11/01a2673d-bbc7-7640-b742-a53d189e8783/otherness-geometry/Fisher.md) starts with supplied binary masks. [The braid proof](Proof.md) constructs each mask from an actual closure. Fix the endpoint permutation and cancel it. Let $m=n-1$ and $N=2^m$. The pure intensity state is an even sign vector with $m$ free bits. Two-component closures correspond to all $N-1$ nonzero masks, since a cut and its complement agree on even vectors. Choose the representative omitting strand n. Convert intensity 2 to +1 and 0 to −1.

For signed pure braids the state instead has coordinates $(s',x)$ with $s'=s c(D)$ and $x$ the adjacent-pair coefficients of D. These coordinates are one-to-one. The $N$ choices of crossing directions for the chain of knot closures give answers $s'(-1)^{t\cdot x}$, now **including** the zero mask. Both models allow the target to include every suffix via the recovered state. These particular designs use fewer types of suffix.

Supply a reproducible symmetric readout error with probability $(1-h_t)/2$ for each question, $0\le h_t\le1$. Record both question and answer with question probabilities $\lambda_t>0$. For conditional means $m_t$, differentiating $\lambda_t(1\pm m_t)/2$ gives
$$ds^2=\sum_t\lambda_t\,dm_t^2/(1-m_t^2).$$
In the full family of independent conditional means at fixed design, coordinates $\sqrt{\lambda_t}\arcsin m_t$ flatten the metric. The corners at perfect reliability are understood by completion. This Fisher distance allows interpolation in that statistical family. It need not be a distance along physically realizable braids.

Take equal weights and a common $h>0$, and write $\theta=\arcsin h$. Every vector has norm $\theta$.

* **All two-component cuts, intensity.** A pair of different inputs disagrees on exactly $N/2$ cuts. The inner product is $-\theta^2/(N-1)$. The $N$ records form a regular simplex of dimension $N-1$.
* **All chain knots, intensity.** The entire design is one point.
* **All chain knots, signed.** The $N$ rows at positive reference sign are orthogonal by binary character orthogonality. The negative rows are their antipodes. The $2N$ records form a cross-polytope in dimension $N$. Squared distance is $2\theta^2$ across different labels and $4\theta^2$ within a central pair.
* **Just the minimum signed knot set.** Keep the reference and the m single flips with equal weights. The inverse in [Probe.lean](Probe.lean) shows that every sign vector occurs. The records form an n-cube scaled by $\theta/\sqrt n$. [Rotate the actual three-strand cube](index.html). The positive triple crossings used in the display flip two axis conventions. The geometry is unchanged.

At three strands this gives a tetrahedron, a point, a four-dimensional cross-polytope and a three-dimensional cube. The cube and cross-polytope support exactly the same decisions in the noiseless experiment. **Recovery equivalence does not fix a metric.** A concrete pair is a one-coordinate change versus a two-coordinate change excluding the antipode. The cube distinguishes their lengths. The full signed design assigns them equal lengths. All these lengths are conditional on the design. The geometry of a set of deterministic responses is separate from the Hilbert space of the physical implementation.

For unequal reliabilities a signed pair with the same sign has squared distance $4\sum_{t\cdot(x+y)=1}\lambda_t(\arcsin h_t)^2$. Central partners give four times the entire weight sum including the reference. Together these recover every weighted squared angle by Walsh inversion, including the missing constant coefficient. Without known design weights the products alone are identified. This calculation transfers the earlier inverse-distance argument to the signed case.

## A different geometry at fusion boundaries

[Gorantla and Hsin, arXiv:2612.23322v1, eq. (9), Theorem 3.1 and sections 4.1–4.3](https://arxiv.org/pdf/2612.23322) consider anyon permutations in a layered SymTFT. Their no-go theorem assumes a boundary description by gapped junctions and no permutation of the boundary theory's own anyons. The crystalline example excludes additional crossing and rotation-center data. Here we retain only their finite junction-label problem with trivial boundary topological order.

In the bit basis $e,m,e',m'$ use $q(x)=x_0x_1+x_2x_3$. Their order-four map sends the four generators to $e+e',m,m+m',e'$. Direct enumeration in [extensions.py](extensions.py) finds 35 binary planes, 15 isotropic for the polar pairing, and six with vanishing q. On the latter six, in the [logged order](extensions.log), the action is $(0\,4\,5\,1)(2\,3)$. Thus no label is fixed by g, two are fixed by its square and all six by its fourth power. This checks the finite part of their example. The distinction between polar and quadratic isotropy is essential, as in [the local closed route](../../obelisk-v7/OPEN.md#L3946).

**Graph extension and exact repair.** Supply a connected graph with each oriented edge carrying $g^{a_e}$, reversed by inversion. A compatible labeling must transport a chosen plane along each edge. This is a mathematical network of label constraints. It does not assert that every such graph is a lattice symmetry. Choose a tree, propagate a root label and evaluate the $b=|E|-|V|+1$ remaining cycle sums modulo four.

* If any sum is odd, there are zero assignments.
* If all are even with one equal to 2, there are two.
* If all are zero, there are six.

Indeed the root must be fixed by the subgroup of cycle transports, and that condition suffices along every edge. With the graph and local list of six options alone, a cycle with sum 0 and a cycle with sum 1 collide. If only linear binary queries of the cycle parities are permitted, feasibility requires **exactly b** queries in the worst case. On the all-zero branch fewer than b rows have a nonzero common null vector, realized by assigning the corresponding chords odd exponents. It follows the same path and is infeasible. Reading the b fundamental parities attains the bound. A direct global feasibility bit would cost one for $b>0$ under a different menu. Parities cannot count the assignments when feasible. A single additional bit testing whether all full sums vanish suffices for that tally if available. For two cycles the 16 lifts give 12 impossible, three with two assignments and one with six. [Native result](leaves-checked.result) verifies the feasibility minimum against all three nonzero linear parity queries.

This provides a falsifiable extension of the local boundary census question. In a model with additional data at leaf crossings, two choices agreeing on every transported label could still differ at corners. The graph criterion tests the precise point at which that stronger implication would need a new hypothesis.

