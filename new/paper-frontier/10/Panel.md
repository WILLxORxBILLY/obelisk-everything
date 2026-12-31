# A forbidden graph for reuse tests

Fix an orthonormal reference basis in dimension n. Assume a calibrated symmetric cubic with unit $\mathbf1$, passing every basis idempotence test. Promise a synthesis by at most $n+2$ arbitrary binary linear forms on the same space as in [Papers E](https://github.com/WILLxORxBILLY/obelisk-everything/blob/265ac7c05647dfdaae099f3392d61e5b526359ca/new/correspondences/02/Sites.md#L52-L68). A pair question returns just the verdict on $M_{e_i+e_j}^2=M_{e_i+e_j}$ as a whole map.

**Theorem.** Either all tests pass or the failed pairs form a complete bipartite or complete tripartite graph with at least three vertices per part, plus possible isolated vertices. A fixed panel is universally sufficient exactly when its untested graph contains no $K_{3,3}$ as a subgraph. Consequently the sharp worst-case number, including adaptive verdict-only panels, is
$$
 \binom n2-\operatorname{ex}(n,K_{3,3}).
$$
This characterization uses no charge restriction. It supplies a sufficient test with further filters under the same synthesis promise. Necessity for restricted banks needs lawful witnesses. Knowing the full matrices makes verdict acquisition unnecessary.

## Two hidden dimensions

Write i for the analysis map to all m lane values. The diagonal gives $i^*i=I$. Split the target as $iV\perp W$ with $\dim W=m-n\le2$. Denote by $U(x,y)$ the W part of $i(x)\odot i(y)$ and set $U_x y=U(x,y)$. It is symmetric bilinear with $U(x,x)=0$. Since coordinate multiplication by $i(x)$ is a self-adjoint projection, its compressed defect satisfies
$$
 \langle y,(M_x^2+M_x)z\rangle=\langle U_x y,U_x z\rangle .
$$
This is the upper-left block identity of Papers E. Basis success implies every $\operatorname{im}U_{e_i}$ is totally isotropic. If the images together span a totally isotropic space, all tests pass. Otherwise W is a nonsingular alternating plane. Indeed two isotropic vectors must pair to one, and their span is such a plane. This exhausts W. The unit implies $i(\mathbf1)=\mathbf1$ because the difference from the target ones is in W and is orthogonal to every $U(x,y)$ by the unit identity. These values span W. In particular $U(x,\mathbf1)=0$.

Color each nonzero basis image by its line in W. There are three available colors. Two distinct lines pair to one. By symmetry $U(e_i,e_j)$ can be nonzero only within one color. In each color connect i and j when it is nonzero. Every vertex has positive degree and the degree is even since $U(e_i,\mathbf1)=0$. Thus each used color contains at least three vertices. The sum of two slices of the same color has isotropic image. Across distinct colors evaluate at one neighbor of each index. The two output lines pair to one, so the pair test fails. An index with zero image can never cause a failure. This proves the structure.

## Sharpness and all twenty false forms

For any disjoint triples A,D take their characteristic vectors a,d and $s=a+d$. On those six coordinates use the eight lanes
$$
 e_j\ (j\in D),\quad s+e_i\ (i\in A),\quad a,\quad d .
$$
Use singletons elsewhere. The Gram sum is identity by expansion and all lanes are odd. In the two-dimensional null space the two relations are the three D singletons with d, and the three shifted A columns with d. Both have weight four and their intersection has size one. Pairing the residual with these relations gives $P_Dx\cdot y$ and $P_Ax\cdot y$, where $P_Sx=x|_S+\langle 1_S,x\rangle 1_S$ with zero extension. For the shifted relation expand the three products and add $(d\cdot x)(d\cdot y)$. Thus
$$
 M_x^2+M_x=(P_A x)(P_D x)^t+(P_D x)(P_A x)^t .
$$
This has rank two exactly when both restrictions are nonconstant. Every basis probe passes. The failed pairs are precisely $A\times D$. Rank two forces at least two extra lanes by the compression identity, proving minimality. The construction also works for two odd parts of arbitrary sizes at least three, with their singleton and shifted lists and the same two relations.

On six coordinates the distinct-index coefficients are one precisely on triples containing at least two A indices. These 20 choices are distinct since A is recovered by counting incidences (seven versus three). They account for **all** the false forms by the [packet count](https://github.com/WILLxORxBILLY/obelisk-everything/blob/729095596ed18bb4ae225567925f6ae917db65e1/new/joint-acquisition-frontier/Reuse-rigidity.md#L26-L36), independently replicated in [check.py](check.py). A permutation of the pairing and bank from [Bank](Bank.md) realizes each with ten positive sites in its transported experiment. This does not assert simultaneous legality in one fixed physical installation.

An untested $K_{3,3}$ can therefore conceal such a defect even after padding. Conversely any nonempty failure graph contains one. On the all-pass branch adaptation cannot leave such a subgraph. This proves the formula. Without the lane cap the construction still gives the lower bound. Beyond six the upper bound here needs the promise.

| n | Cuts to hit | Minimum tests | Minimum panels |
|---|---|---|---|
| 6 | 10 | 3 | 255 |
| 7 | 70 | 5 | 252 |
| 8 | 280 | 9 | 82,600 |

[Exact search](panels.py) enumerates balanced cuts on six-subsets and covers them by tested edges. At a minimum each edge must cover something still uncovered when inserted. One edge covers $6\binom{n-2}{4}$ cuts. The search prunes only by these facts, fixes the first edge by symmetry and multiplies counts by $\binom n2$ divided by the minimum size. These are finite extremal graph computations, without a novelty claim about the classical extremal numbers.
