# The compact ratio atlas and its root arrows

Put the output at infinity. For a finite input set $I$ take all injections $z:I\to\mathbb C$, and put
$$
 r_{aik}=\frac{z_i-z_a}{z_k-z_a}.
$$
Use all ordered triples of distinct inputs. The repeated indices in the code are harmless constants, with denominator zero conventionally giving zero in the repeated case only. Take the closure in the product of projective lines. [Compact](Compact.lean) implements this definition directly. A finite ratio $r$ is stored as
$$
 \left(\frac{r}{(1+|r|)^2},\frac{1}{1+|r|}\right),\qquad
 \infty=(0,0).
$$
This is a topological encoding. Holomorphic functions are read in projective coordinates. The complex entry divided by the square of the second recovers r when finite. At infinity the reciprocal ratio is finite. These formulas are continuous in the indicated charts and separate points. Compact proves compactness via closed bounded factors and identifies the smooth fibers exactly with affine orbits.

## Why the closure is the stable sphere

Here is a direct paper identification. At a limit take a sequence of smooth configurations. Choose a largest-distance pair on the full input set, constant along a subsequence. Normalize it to 0 and 1. All positions are bounded and their limits are recorded by the ratios. Group the marks by equal positions. Repeat on each nonsingleton group using its own largest pair. This terminates because two normalized positions are distinct at each step. The parent flag is at infinity on each resulting component. Every component is stable. Using any pair separated in the limit gives affinely equivalent positions by the exact normalization formula. Thus the rooted tree and its component moduli are intrinsic.

Conversely, to evaluate a triple use the first component separating its three labels into at least two groups. At most one of the numerator and denominator differences vanishes there. The homogeneous ratio is therefore determined. More explicitly choose on each component v two child flags and one representative leaf for every child. Choose these recursively so that the first representative of a child component is also the representative used for that child by its parent. Normalize the chosen two positions to 0 and 1. For each internal child w with parent v substitute
$$
 Z_{v,i}=b_{v,w}+t_w Z_{w,i}
$$
for leaves below w. A singleton contributes just its position. Here b denotes the child position and t is a free complex scalar. There are $n-3$ parameters in all, since a vertex with k children contributes $k-2$ positions and each nonroot vertex contributes one scale. Shrink so differences of positions coming from distinct children stay nonzero in that component. After cancelling the factors above the first separating component one obtains analytic homogeneous pairs with no common zeros. All scales nonzero gives a dense set of honest configurations. This proves the reverse inclusion.

Read positions back by normalizing each component's two representatives, using their anchored ratios. To read a child scale take the difference of its two representatives in the parent normalization. On smooth configurations these assignments invert the substitution exactly at every depth. All required ratios are finite at the central tree. Both identities extend by continuity after restricting to the two open chart domains. The coordinates thus give the usual stable-curve charts. In particular a collision internal to w does not force its own parent scale to vanish. This construction also follows from the description by stable marked components and their smoothings, e.g. [Keel](https://doi.org/10.1090/S0002-9947-1992-1034665-0).

[Plumbing](Plumbing.lean) proves the analytic plot and two-sided chart theorem from the regular homogeneous pairs and the **smooth** inverse identities. It includes the normalization at a vanishing denominator. The recursive construction below in [Blowup](BLOWUP.md) and [CoverTrees](COVER-TREES.md) now gives all-depth coverage of the closure via closest-pair deletion. The identification with the stable moduli functor remains a paper argument. [PairChart](PairChart.lean) instantiates them for arbitrary numbers of disjoint pairs in the affine normalization with 0 and 1 apart. Its domain is precisely the open set excluding triple coincidences. Density is proved by a single complex perturbation with distinct moving slopes. This chart by itself does not cover clusters of size three or larger.

## Global equations without choosing a tree

For each proper $S\subset I$ of size at least two, choose an anchor $a\in S$ once. A node S is present precisely when $r_{aik}=0$ for every $i\in S$ other than a and every $k\notin S$. In the tree construction the minimal component spanning S must have no outsider below it, by taking i separated from a in that component. This gives the asserted criterion in both directions. [Incidence](Incidence.lean) also proves laminarity directly in the closure. Close to a node all internal distances from the anchor are less than a quarter of each external distance. The triangle inequality moves the comparison to a common mark of two putatively crossing clusters and gives opposite strict inequalities. This connects the actual node family to [Cluster](Cluster.lean).

A frame $(i,k)$ for S requires all three families
$$
 r_{aji}\quad(j\in S,\ j\ne a),\qquad
 r_{akl}\quad(l\notin S),\qquad r_{aik}
$$
to be finite. The local equation is $t=r_{aik}$. Choose the farthest interior and nearest exterior mark from a in the approximating configurations. A single choice occurs arbitrarily near the limit by finiteness. The first two ratio families then have modulus at most one along those configurations. At a node the middle-scale equation is zero, giving coverage. Off the divisor also allow the trivial frame with equation 1. Compact proves openness and the exact zero criterion, using the product of three ratios and continuity. At the node, in the tree coordinates i must be separated from a on the component for S and k must first separate at its parent. Thus this equation is the child scale times a holomorphic unit, with multiplicity one.

On changing to $(j,l)$ the multiplier is
$$
             u=r_{aji}\,r_{akl}.
$$
It is defined at the simultaneous zeros. Transitions from and to the trivial frame use t and its reciprocal on the appropriate open sets. The equation identity, invertibility and triple product law follow by continuation from smooth configurations. Dividing two vanishing equations at a node would lose precisely this data.

## The root presentation and the three-pair test

[Atlas](Atlas.lean) takes the simultaneous open cover, with roots $s_S^5=t_S$ on each patch and arrows over the same base point
$$
    m_S^5=u_S,\qquad m_S s_S=s'_S.
$$
Composition is multiplication. The groupoid laws, surjectivity, transitivity in each fiber and stabilizer description are verified. An arrow keeps its multiplier even at a zero. [Incidence](Incidence.lean) proves every arrow extends to a local homeomorphism of these actual root graphs. It takes a local fifth root of the unit itself through the prescribed multiplier. On analytic plots the lifted multipliers are analytic. [Kummer](Kummer.lean) proves the uniqueness, triple corrections and normal derivatives, and eliminates the extra free factors away from the active nodes. This is a presentation by equations and local arrows. Stackification, the full manifold proof for arbitrary trees, and marking gerbes for linear lifts are outside the formal result.

[Triple](Triple.lean) uses $d$ named pairs and three additional marks at $0,1,\infty$. At distinct pair centers $p_j$ avoiding 0 and 1, place the chosen anchor and the other leaf at
$$
                    p_j,\qquad (1-s_j^5)p_j.
$$
Taking the outsider at 0 gives exactly $s_j^5$ as the anchored ratio. Lean checks the inverse in coarse parameters, frame validity at the center, equality of equations, and that only the d pair divisors occur. It identifies the automorphism parameters with d independent fifth roots of unity. At $d=3$ this constructs a point of the open three-pair locus of N with six chart parameters. The row and column specializations needed in N lie deeper. Their identification in the lifted period geometry remains separate.
