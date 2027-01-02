# From one comb to every point

**Theorem Q, first differential in arbitrary arity.** For each $n\ge4$ take the all-τ Fibonacci sphere block in the conjugate embedding and the polarizable variation on the ordered compact fifth-root charts specified in O §1. Orient the grading there so that the vacuum-to-τ ratio agrees with the normal rotation. The first Hodge line L is unique, the next piece has rank $d=n-3$, and
$$
                  TX_n \longrightarrow L^*\otimes E_1
$$
is a holomorphic isomorphism. In particular its determinant never vanishes. The first period line is a negative immersion upstairs for every such n. This assertion concerns only its tangent directions. At ten points $E_4$ has rank one. The argument adding negative directions in O §§4–5 still requires $E_4=0$.

The theorem is a paper result conditional on the geometric inputs in O §1, with the Lean implications below. It replaces the global computation of O §2 by a proof independent of n. The small matrices in that section give an independent check through nine. No Picard presentation of the higher-dimensional space, GAGA, averaging over label permutations, or assertion about the cone of curves is needed.

## 1. A four-point argument with two ordinary charts

Measure degree on the reduced four-point substack by the integer degree of the **fifth power** downstairs. The fixed-mark and fixed-node gerbes may have no section. Every local character has fifth power one in the independent plumbing charts. Thus each line to the fifth power descends. The order is five even when six independent factors act. See [the descent calculation](CHARTS.md). Use the ordinary line classification on the sphere. In the usual coordinates $z,1/z$, a section of degree k is a pair of entire functions satisfying
$$f(z)=z^k g(1/z)\qquad(z\ne0).$$
If $k\le0$ then f has a finite limit at infinity and is constant by Liouville. If $k<0$ that limit is zero. Consequently a nontrivial such section has degree zero and is nowhere zero, including at infinity. These are the actual functions in Sphere.rigid in [Global](Global.lean).

On a rank-two moving block the two types are adjacent by the argument in O §1. Let l be the integer degree of the fifth power of its upper line. We first prove $l>0$ without a curvature integral. Otherwise its dual fifth power has a nonzero section represented by $1,z^{-l}$ in the two charts. The squared norm attains a positive maximum M. In a parallel frame centered at a maximizing lift, the period line is spanned by $(1,w)$ with $w(0)=0$, $|w|<1$, and the polarization has signs $(+,-)$ after orienting this block. The squared norm of the dual fifth power on a local section is
$$ |a(s)|^2/(1-|w(s)|^2)^5.$$
Here a is holomorphic even if the maximizer lies over a root point. Thus $|a(s)|^2\le M(1-|w(s)|^2)^5\le M=|a(0)|^2$. The maximum principle forces a to be locally constant. It follows that w vanishes locally. The identity principle on continued flat frames would make the period line parallel, contrary to the two noncommuting channel tests with no common invariant line. This proves positivity. The Lean proof uses the two closed unit disks for attainment and the local formula for every section of the dual power.

The moving cotangent has fifth power of degree $5(-2)+3(5-1)=2$. Locally $dt=5s^4ds$ accounts for each 4. The determinant of the flat rank-two system has degree zero since its descended fifth power is flat on the sphere. Its lower line therefore contributes $-l$. The fifth power of the differential has degree $2-2l\le0$. It is nontrivial by the same irreducibility. Sphere.rigid now gives
$$l=1,\qquad \text{the moving differential is nowhere zero}.$$
At a degeneration the nonzero linear term intertwines the two tangent characters. Only the upper τ choice works in the chosen orientation. The derivative at the root is taken in s. This is a second proof of O §1, independent of the ordinary zero count. Triangle in Global takes the metric and the indicated two-chart transition of the derivative, with no degree positivity or zero-divisor identity assumed.

The type calculation on the comb and its propagation by flips in O §1 use no cutoff in n. [Fibers](Fibers.lean) realizes the equivariant vector bundle in a parallel frame on a comb chart. At the origin the first two graded ranks are $1,d$. Restrict the first differential to each moving coordinate with all other labels τ. Its target is the singleton vacuum channel. The equality between its fifth component power and the appropriate sphere section up to a nonzero frame factor gives the axis condition of GlobalDegree.Comb. The proof of seed only needs the implication from a zero component to a zero of that section. Hence the determinant is nonzero at this one comb.

## 2. Cancellation one fixed edge at a time

On any moving four-point curve take the conormal sequence in root coordinates, restricted to the reduced curve. Its cotangent contribution is 2 in the integer convention. Each other node contributes its conormal line. At an attachment the fifth power is the tensor product of the two ordinary branch cotangent lines by the plumbing equation. The fixed branch contributes zero degree. The moving branch contributes one. For instance the universal four-point family comes from the product of the parameter and point spheres by blowing up the three intersections of the diagonal section with the constant sections at $0,1,\infty$. Each constant section goes from self-intersection zero to $-1$ and the diagonal goes from two to $-1$. The relative cotangent at the section is dual to this normal. A node strictly inside a rigid branch has two fixed flags and contributes zero.

In a trivalent refinement the first lower grade has just one vacuum edge. The two endpoints of any such edge are failed vertices. Two distinct edges in a tree touch at least three vertices, so no further edge can be vacuum at that grade. Conversely a single vacuum edge is always admissible. The all-active fixed summand supplies the moving lower line of degree $-1$. A vacuum at a fixed edge touching the moving component leaves a three-τ moving block of rank one and degree zero. A vacuum farther inside the branch retains four τ flags, so its contribution is the upper line of another rank-two block of degree one. There is no assumed isomorphism between Hodge variations on different curves.

| Fixed edge | Fifth conormal degree | Contribution to fifth determinant of $E_1$ | Sum |
|---|---:|---:|---:|
| Attached to moving component | 1 | 0 | 1 |
| Inside a rigid tail | 0 | 1 | 1 |

With $k=d-1$ fixed edges, the fifth determinant of the first differential has degree
$$2-1+\sum_{i=1}^k 1-(k+1)=0.$$
This is the compensation and balanced calculation in Lean. Only the dichotomy of local summands enters. In particular a nonzero value anywhere on this curve suffices for nonvanishing everywhere by the two-chart result.

## 3. Reaching the one-dimensional strata

Hold one named leaf out as output. Swapping children at a vertex preserves the same unordered trivalent point. A binary rotation inside any larger tree replaces a single internal split. Collapsing that split gives a four-valent vertex, and the two endpoints are on its compact moving curve with all other branches fixed. To connect two trees with the same leaf list up to permutation, bring the same named leaf to the front in both trees. Work recursively inside the child containing that leaf, use a swap if needed, and rotate once to expose the leaf. Then repeat on the shorter trees. [Skeleton](Skeleton.lean) checks this for arbitrary names, including the preservation of labels at all intermediate moves.

Thus propagate from the comb to every trivalent point and from any trivalent refinement to every point on every one-dimensional stratum. This step uses only the local incidence of the two endpoints with a moving sphere. The case $d=1$ already covers the whole base.

## 4. Detecting a zero in higher dimension

The following general lemma is the reason the curve computation suffices. In a compact space stratified by integer dimensions, suppose each stratum has compact closure with only lower strata added. On every stratum of dimension at least two suppose there are global coordinates identifying it with an open subset of complex affine space. Let a closed set Z be locally cut out there by one holomorphic equation. If Z misses all the strata of dimensions zero and one, it is empty.

Indeed take the smallest dimension of a stratum meeting Z. Its intersection K with Z is compact since no point of its frontier meets Z. Write x,y for two complex coordinates. At a maximum on K of $H=\operatorname{Re}x+|y|^2$, hold the remaining coordinates fixed and use the translated disks
$$ (x,y)\mapsto (x+t-2\overline y\,s,\ y+s),\qquad t\ge0.$$
The height increases by exactly $t+|s|^2$. Thus a local defining function on the central disk vanishes at its center alone. For small positive t it has no zeros on the entire small closed disk. On a fixed small boundary circle the modulus remains strictly greater than at the translated center by compactness and continuity. Applying the maximum modulus principle to the reciprocal contradicts this inequality. This proof works with a different scalar equation in every patch. Codimension matters. Two equations $x=y=0$ can cut out a compact point inside the affine plane.

Apply the lemma downstairs to the determinant zero set, which is closed by continuity in the finite root charts. An ordered open stratum is a product of ordinary configuration spaces with three special points fixed separately on each component. The remaining coordinates avoid $0,1$ and pairwise diagonals on each component. This is an open affine-coordinate domain. Along that stratum all persistent root coordinates are zero, and the other coordinates are ordinary. A local frame on a lift therefore gives a holomorphic defining function there. This argument needs no global scalar trivialization. [Horizon](Horizon.lean) proves the disk argument from Mathlib's maximum principle and compactness, then the stratum induction. This proves Q.

## 5. Exact certification boundary

The Lean theorem Skeleton.topDifferential concludes that the specified closed zero set Z is empty from local incidence, the comb model, the two-chart section data and affine patches. It derives the connecting paths, the integer degrees of the moving lines, nonvanishing and the global propagation. It does not construct the compact moduli stack, prove the classification of holomorphic line bundles on the sphere, identify its plumbing and flat continuation maps with the Lean coordinates, or construct the global Hodge variation. In particular the two-chart representations of the actual sections with the specified transition exponents are supplied by the geometric arguments in §§1–2. No theorem here upgrades an applied Hilbert-space operation to a native command.
