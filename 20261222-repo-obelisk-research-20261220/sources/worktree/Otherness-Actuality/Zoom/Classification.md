# Why the five connected families suffice in all finite ranks

Written derivation, using the basis theorem of [Ahmet I. Seven, §3, Theorem 3.3 and Proposition 3.4](https://arxiv.org/pdf/math/0303098#page=3). This use was prompted by the [other session's universal-space argument](../../witness-encounter/convergence/Bound.md). Here we work directly on the nondegenerate comparison space V. The argument below is not a Lean formalization or a priority claim.

Take the [earlier census convention](../Recursion/README.md). S consists of distinct nonzero vectors spanning a finite nondegenerate alternating binary space of dimension d. Its positive comparison graph is connected. A positive pair includes its sum in S. Each transvection with axis in S permutes S.

Choose a connected basis inside S by repeatedly following a path to the first vertex outside the current span. Its predecessor pairs positively with it, so some basis member does too. Basic moves on that basis stay inside S by positive closure. Seven's tree reduction and two cases apply to this basis.

**Tree containing E6.** The transvection group of the basis has exactly two orbits on nonzero vectors, distinguished by the quadratic refinement Q taking value one on the basis. S therefore contains the entire value-one orbit and either none or all of the other. The outcomes are the two possible quadratic types or the full space minus zero.

**Other tree.** In dimension at least three the reduction gives D(m,k). Two leaves with identical neighborhoods would sum to a nonzero radical vector, so k=1 and the graph is a path. Dimension two is also a path. Set N=d+1, odd. Model the path basis by consecutive edges in the even subsets of N marks, pairing by the parity of intersection. Their Gram matrices coincide and the edges form a basis. Their transvections are adjacent permutations of marks. S is therefore a union of whole nonzero even weight levels, containing weight two.

* With no levels besides 2 and possibly N−1, the outcomes are the edges on N marks or the edges on N+1 marks. In the second case identify the complement of singleton i with the edge from i to the added mark. The comparisons agree. N=3 gives just one triangle.
* Otherwise an even weight k between 4 and N−3 occurs. Two k-sets can intersect in k−3 marks because k+3≤N. Their positive sum gives weight six. From weight j and six, intersection one produces j+4 whenever j+4≤N−1. Hence all weights congruent to 2 modulo 4 occur. If those are the only levels, S is exactly the value-one set of Q(A)=|A|/2 modulo 2, whose polarization is the given form.
* If any multiple of four occurs, intersection five with a six-set decreases j by four whenever j≥8, since j+1≤N. This reaches four and the upward step gives every positive multiple of four as well. Then S is full.

This exhausts the cases. For d≥8 the five sizes are distinct: the two binomial coefficients for d+1 and d+2 marks, the two numbers 2^(d−1) ± 2^(d/2−1), and 2^d−1. The smaller quadratic size is already larger than both edge sizes at d=8 and grows faster thereafter. The edge sets span via the even-subset model, quotienting by the all-ones radical on even mark counts. They are connected and closed. Full nonzero spaces are connected by common positive neighbors. For completeness, a quadratic value-one set spans since for nonzero x, its affine hyperplane of positive partners cannot have constant Q: the polar form on the direction hyperplane has rank d−2. Similarly, to connect distinct orthogonal value-one vectors x,y, impose pairing one with both. The direction space has polar rank d−4, positive for d≥6, so that affine space has a value-one point. Closure is the polarization identity. The two quadratic types and their sizes follow by splitting into binary planes as in the census.

The small ranks 2,4,6 give 1,2,4 connected types respectively by the earlier exhaustive checks. At rank four the six-point quadratic type is two disjoint triangles and the ten-point type coincides with the edges of five marks. At rank six the smaller quadratic type coincides with the edges of eight marks. Thus c_j=5 for j≥4 in this model. The earlier multiset argument gives

    Σ A_m t^m = (1−t)^4 (1−t²)^3 (1−t³) / ∏_{j≥1}(1−t^j)^5.

This classifies finite separated populations closed on positive disagreement, with the zero row adjoined for the total count. Arbitrary subsets, duplicate multiplicities, physical occupation and infinite rank are outside this conclusion.
