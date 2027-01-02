# A smaller Hodge input for the Fibonacci block

This companion to [O §1](THICKENING.md) gives a paper proof of the compact-chart step from an open-configuration result. It also repairs a point in a preprint proof of the finite atlas construction. The argument concerns an individual complex variation. No compatibility of Hodge types under sewing, uniqueness of a Hodge grading, or faithfulness of projective monodromy is required.

**Claim.** In the even-sector identification of O §1, it suffices to use the flat isomorphism of [Godfard, Construction v1, Theorem 3.3 and Remark 3.4](https://arxiv.org/pdf/2402.16804v1) on a dense smooth open. The required variation on every marking-root chart follows using ordinary smooth projective Hodge theory, resolution of pairs and the analytic argument below. In particular one may omit both the compact Hodge existence theorem and the identification of the TQFT intersection pairing as a polarization from this route. The flat isomorphism, the ribbon identification and the classical background theorems are external mathematical inputs.

This reduces the hypotheses of a proof of O. It does not claim a new general extension theorem. Compare Griffiths, *Periods of integrals on algebraic manifolds III*, Publ. Math. IHÉS 38 (1970), especially the extension result cited in Construction §6.2. Our local proof keeps track of finite rotations, the positive metric and the full flag at multiple nodes. The last local extension argument is formalized in [Removable](Removable.lean).

## 1. A correction about finite root charts

Fix the output marking at infinity and let $k=n-1$. The output-root orbifold has pure disk group modulo fifth powers of twists as fundamental group. See [Godfard, Hodge structures v2, Remarks 2.23 and 2.32](https://arxiv.org/pdf/2406.07459v2). The ordered effective base also kills the full twist. The abelian linking coordinates of a twist enclosing $S$ are the indicators of the pairs contained in $S$. This follows by following the difference of the two point coordinates through one positive rotation. Reducing modulo five therefore defines a finite quotient. At a tree the node clusters are nested or disjoint, proper subsets of the input set of size at least two. The output rotation corresponds up to orientation to the full cluster.

The argument in Construction v1, Theorem 6.2, p. 61, chooses a point inside an outermost active circle and inside no other active circle. Such a point need not exist. Take active clusters $\{1,2,3,4\},\{1,2\},\{3,4\}$ and at least one further input. There is a direct repair.

Include the full cluster as root. In each cluster S group the maximal proper subclusters and all remaining singletons as children. There are at least two children. Choose a pair $p_S$ from different children. The ancestors of S, including S, are exactly the clusters containing this pair. Hence for a rotation vector a with pair coordinates b one has
$$
 b(p_S)=\sum_{T\supseteq S} a_T,\qquad
 a_S=b(p_S)-b(p_{\operatorname{parent}(S)})
$$
for every proper S, and the full coefficient is the root pair coordinate. This is a left inverse over any additive abelian group. [Cluster](Cluster.lean) proves the pair and parent existence from finite laminarity and the minimum cluster size, recovers every coordinate by this formula, and specializes to the effective fifth-root quotient. In the effective case the differences annihilate the common all-ones vector. In the output-root case retain the root coordinate too. Thus every local inertia injects into the finite quotient. The associated covering kills all stabilizers and gives an ordinary manifold. This calculation is independent of the Fibonacci representation. For the compact-chart extension below one can simply work on local uniformizers.

## 2. Producing a polarized variation on a dense open

Take n labels in the range of O. Use color 2 for the k disk inputs and for the output, with $r=5$ and auxiliary point count $m=n-2$. The smooth base has a global coordinate normalization given by three named points at $0,1,\infty$. This trivializes the output tangent line and allows a section of its root gerbe. Pull the open flat isomorphism to this section. Its right side is the image
$$
 \operatorname{im}\bigl(R^m p_!\mathcal L\longrightarrow R^m p_*\mathcal L\bigr)
$$
for the family of unordered configurations of m auxiliary points on the punctured sphere. The rank-one system $\mathcal L$ includes the sign character and has finite monodromy. The auxiliary points are distinct, so the unordered space over this section is a smooth variety. By finite covering theory and Riemann existence we can take a finite étale cyclic torsor trivializing the line. Over the chosen complex embedding, project to the character summand corresponding to $\mathcal L$ in the regular local system. Finite pushforward commutes with both support conventions and the character projector is exact.

Here is a construction on that cover which needs no general assertion that a sub-local-system of a family of geometric origin carries the desired grading. It also avoids any indexing convention about a weight-zero piece in Construction §6.2. The weight used here is m.

After shrinking the base to a dense Zariski open, compactify the covering family equivariantly as $U=Y\setminus D$, with Y smooth projective over the base and D a relative simple normal crossings divisor. For this use the closure of the graph of all deck translates of a quasi-projective embedding over the base, equivariant resolution of the pair in characteristic zero preserving U, then generic smoothness for the finitely many strata and their closures. All fibers of U have complex dimension m. Everything below is taken over this smaller open. The ordinary polarizable variation on $H^m(Y)$ comes from smooth projective Hodge theory, using a relative ample class and Lefschetz decomposition. Deck transformations preserve the Hodge structure, and averaging a polarization over them gives an invariant polarization.

Write Y, D and U also for individual fibers. Put
$$
 A=\ker\left(H^m(Y)\longrightarrow\bigoplus_i H^m(D_i)\right).
$$
Then $A=\operatorname{im}(H_c^m(U)\to H^m(Y))$. Indeed by the pair sequence the latter image is the kernel of restriction to the union D. To see why checking the components suffices, resolve the constant sheaf on D by the alternating complex of the constant sheaves on its nonempty component intersections. This is exact on stalks by the augmented simplex complex. Use smooth complex de Rham forms on the intersections to calculate the total cohomology. On each compact Kähler space in this diagram, including Y, the natural maps
$$
 \Omega^\bullet \longleftarrow \ker d^c
 \longrightarrow H_{d^c}^\bullet
$$
are quasi-isomorphisms with differential d on the left and zero on the right, by the $dd^c$ lemma. Here $\Omega^\bullet$ means global smooth forms. For example, d of a $d^c$-closed form is $dd^c$-exact, so d induces zero on the right. Every $d^c$ class has a d-closed representative by the same correction, and a closed representative that vanishes in $d^c$ cohomology is $dd^c$-exact. The other comparison follows by interchanging the operators. All maps commute with holomorphic restrictions, hence give quasi-isomorphisms of the finite total complexes, by filtration by column. The restriction from Y in the right-hand complex lands entirely in column zero, where it is precisely the tuple of component restrictions. If every entry vanishes, the cochain itself vanishes. The reverse implication is restriction.

These component maps are flat morphisms of pure variations, so A is a subvariation. In detail the kernel is flat of constant rank and its intersections with the types have locally constant dimensions by upper semicontinuity and constant total dimension. The filtration and transversality restrict. By Poincaré duality with compact support,
$$
 \ker\bigl(H^m(Y)\to H^m(U)\bigr)=A^{\perp_{\rm cup}}.
$$
Indeed pairing a restricted class against any compactly supported class is the cup pairing upstairs against its extension by zero. The cup pairing is flat and respects complementary Hodge types, so this annihilator, and its intersection with A, are also subvariations. The required image on the covering family is thus
$$
 A/(A\cap A^{\perp_{\rm cup}}).
$$
Use the orthogonal complement of the denominator **inside A for the averaged polarization** to realize this quotient as a polarized subvariation. The restriction of a polarization to a subvariation is nondegenerate by definiteness on each type. The deck character space is now a polarized complex subvariation by the same argument. This constructs the open input without identifying the polarization with the skein pairing. The marking inertia acts by finite scalars, so the grading on the section of the gerbe gives a grading over the gerbe on the same open. Transfer to the Fibonacci block by the scalar twist and braid comparison of O §1.

## 3. Removability on the root disk

**Lemma.** A polarized complex variation on $0<|s|<1$ whose flat system is trivial extends uniquely over zero. The estimates work with additional parameters on a smaller polydisk. In application we first pass to the root coordinate, so the original meridian may have order five.

Work in a parallel frame. Write h for the flat polarization, H for the positive metric obtained by correcting the signs on the types, D for the graded connection, and A for the lowering coefficient in direction s. Thus the full connection is $D+A\,ds+A^*\,d\bar s$, with adjoint for H. The sign follows by differentiating h between adjacent types, whose signs are opposite. Separating the degrees of flatness gives
$$
 D_{\bar s}A=0,\qquad R=[D_s,D_{\bar s}]=-[A,A^*].
$$
The holomorphic structure is the one induced on the associated graded, as in [Local geometry](LOCAL.md). All arguments here take place on the punctured domain.

**Schwarz estimate.** Put $E=\operatorname{tr}(AA^*)$. Let J act on successive pieces by the integers increasing by one in the lowering direction, centered by subtracting their rank-weighted mean. Put $K=\operatorname{tr}(J^2)$. If $K=0$ the flag is constant. Otherwise $[J,A]=A$, hence
$$
 E=\operatorname{tr}(J[A,A^*]),\qquad
 \|[A,A^*]\|_{\rm HS}^2\ge E^2/K.
$$
At a point with $E>0$, the log norm formula for the holomorphic section A of the endomorphism bundle gives
$$
 \partial_s\partial_{\bar s}\log E
 \ \ge\ -\operatorname{Re}\operatorname{tr}([R,A]A^*)/E
 =\|[A,A^*]\|_{\rm HS}^2/E\ \ge\ E/K .
$$
The discarded term is the squared perpendicular derivative divided by E. This formula also follows by differentiating $\operatorname{tr}(AA^*)$ twice and using Cauchy–Schwarz. In a disk of radius R about a point, in the centered coordinate t, compare with $v=2KR^2/(R^2-|t|^2)^2$. One has $\partial_t\partial_{\bar t}\log v=v/K$. On a disk compactly contained in the domain, $E/v$ tends to zero on the circle and cannot have an interior maximum greater than one by the preceding inequality. Thus $E(0)\le 2K/R^2$. Apply this to the pullback by $s=\exp(-w)$ on the right half-plane, taking radii up to $\operatorname{Re}w$. The coefficient transforms by the derivative of the coordinate. We obtain
$$
 E(s)\le\frac{2K}{|s|^2\log^2(1/|s|)} .
$$
This estimate implies finite area and shrinking circle lengths. Its radial length bound alone is divergent.

**Uniform positive metric bound.** For a nonzero flat vector v put $f=H(v,v)$, conjugate-linear in the first slot. From the two flat-section equations and $D_{\bar s}A=0$ one gets
$$
 f_s=-2H(v,Av),\qquad
 f_{s\bar s}=2(\|Av\|_H^2+\|A^*v\|_H^2).
$$
Cauchy–Schwarz applied to $H(v,Av)=H(A^*v,v)$ in both ways gives $|f_s|^2\le f f_{s\bar s}$. Hence $\log f$ is subharmonic. Its radial derivative has magnitude at most $4\sqrt E$. The Schwarz estimate gives growth at most a constant times $\log\log(1/|s|)$ plus a constant as $s\to0$. Compare on the annulus $\epsilon\le |s|\le\rho<1$ with the harmonic function interpolating the two circular maxima of $\log f$ in $\log|s|$. At each fixed interior point the contribution from the inner boundary tends to zero as $\epsilon\to0$. Thus f is bounded by its outer maximum. Applying this to a fixed basis gives a uniform upper bound for H. In matrices $H=hP$ with P the sign involution, so $H^{-1}=h^{-1}Hh^{-1}$ gives the lower bound.

**The full flag.** In the fixed frame the period flags stay in a compact subset of the polarized domain. Indeed for any sequence take a convergent subsequence of H with positive limit and of the H-orthogonal type projectors, which are uniformly bounded by the two metric bounds. The limits still give a direct splitting of the same ranks and polarized signs, since those identities pass to the limit. Flags determine the splitting by successive h-orthogonal complements.

Let F be the holomorphic map to the flag manifold given by the cumulative Hodge filtration. In the metric of each Grassmannian induced by H its tangent is the arrow from the last included piece to the next, by transversality. The sum of those squared norms is E. Uniform equivalence to a fixed Euclidean metric bounds the squared flag derivative in a fixed product metric by a constant times E. Thus its area near zero tends to zero and the diameters of the circle images are $O(1/\log(1/|s|))$.

**A circle-average proof of extension.** Only compact range and shrinking circle diameters are needed from this point on. The argument applies to any holomorphic map of a punctured disk into a complex manifold with these two properties. Take an accumulation point p in the compact range closure. Choose holomorphic coordinates centered at p, scaled to contain a closed ball of radius three. On the target let h be the coordinate norm truncated at two, equal to two outside the chart. Let f be the coordinate vector tapered continuously to zero between radii $3/2$ and two and zero off the chart. These continuous cutoffs are uniformly continuous on the compact set. The inverse coordinates are defined on the closed unit ball.

On a sufficiently small circle of radius R about the puncture, $h\le1/4$ throughout. Indeed one can find a point arbitrarily close to p on some sufficiently small circle, and use uniform continuity and the shrinking diameter. Choose R so small that the oscillation of f on each circle of radius at most R is also at most $1/4$. Use the same symbols for the pullbacks.

If $h\ge1$ somewhere inside the punctured disk, take the largest radius r of such a point, attained by compactness away from zero. At this radius $h\le1$ everywhere by outward continuity, with equality at some x. Thus f is genuinely holomorphic throughout a neighborhood of the intervening closed annulus. Its circle average
$$ A(\rho)=(2\pi i)^{-1}\int_{|z|=\rho} f(z)\,\frac{dz}{z} $$
is constant there by Cauchy's theorem. But $\|A(R)\|\le1/4$ and $\|A(r)-f(x)\|\le1/4$, contradicting $\|f(x)\|=1$. Consequently the whole punctured tail remains in the unit chart. The bounded coordinates extend by the removable singularity theorem. The limit belongs to the polarized domain by compactness. Successive orthogonal complements recover the smooth types. Griffiths transversality continues by continuity of the derivative in the closed horizontal subbundle.

The theorem RootExtension.shrink constructs a limiting point in the given compact set and a local analytic coordinate extension. It derives the choice of outer circle, annular obstruction and bounded removal. Inputs include continuous cutoffs representing holomorphic charts, compact range, continuity and the shrinking-circle estimate. In particular it does not assume a single chart containing the tail. [MetricExtension](METRIC.md) now derives a sharper bound and the angular extension from local jet and comparison inputs. The realization of those jets remains a paper argument. Without shrinking diameters the pole $1/z$ has constant annular average yet escapes every bounded disk in the affine coordinate. Without holomorphicity a purely radial function can have zero circle oscillation and no limit.

## 4. Multiple nodes, overlaps and scope

For one missing coordinate hyperplane and additional disk parameters, the metric bounds above are uniform over compact subsets of the parameters by the bound on the outer circle. Apply the ordinary disk estimate of §3 in each transverse direction with fixed radius bounded away from zero. The flag maps are uniformly Lipschitz in those parameters, including as the missing coordinate tends to zero. Thus the slice extensions are jointly continuous. Around any limiting flag choose a single coordinate chart by continuity. Cauchy's integral in the missing coordinate on a fixed small circle gives joint holomorphicity. Now add back each hyperplane in turn, regarding other punctured coordinates as locally ordinary parameters. This handles any normal crossing.

The auxiliary shrinkage in §2 causes no problem. A smooth missing analytic submanifold of codimension c is locally $\{z_1=\cdots=z_c=0\}$. First restrict to $z_1\ne0$ and extend across $z_1=0$ by the previous paragraph. The result agrees with the original data everywhere both are defined, by continuity. Apply this successively to the smooth locus of the omitted analytic set and to its lower-dimensional singular loci. The flat system is already defined on these charts, so every local use of a parallel frame is legitimate on a small ball.

Finally a meridian of the Fibonacci linear lift has fifth power one by balancing, including its finite framing corrections. On $t_i=s_i^5$ the pullback therefore has trivial local monodromy around every puncture. Equivalently use the given flat bundle on the root charts from O §1. Its constant polarization extends in the parallel frames. Rotation equivariance and agreement of the extended flags on overlaps hold on the dense open and persist by uniqueness, even at the chart origin. The resulting variation is on the compact orbifold with its marking gerbe. All further restrictions to fixed-node summands may use the reduced chart argument of O §1.

This derivation uses no generic assertion that a flat extension alone gives a Hodge extension. It starts with a **polarized variation on the dense open**, and it uses trivial local monodromy on the uniformizer in the estimate on single-valued flat sections. The general existence of that variation is reduced here to a specific flat comparison and ordinary projective geometry. Neither those inputs nor this analytic removability proof is represented as an end-to-end Lean theorem.
