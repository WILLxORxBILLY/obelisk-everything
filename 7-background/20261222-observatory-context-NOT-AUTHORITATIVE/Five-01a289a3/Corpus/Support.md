# How small can an invisible difference be?

O060–O064 concern surviving references to hidden origins. X025–X039 ask about the same row under different cuts. B014–B016 ask whether the carrier realizes their joint answers. In each case we need the quantifiers in the right order. Two specified origins can be told apart, yet two probability distributions over origins can be indistinguishable. The minimum size of such a collision depends on the permitted joint tests. Here we derive that size and give every equality case on the unrestricted binary domain.

## 1. Derive the linear experiment

Let $x\in\{0,1\}^m$ be chosen once per run. A menu reads a specified subset of coordinates jointly. Denote the downward closure of the permitted menus by $\mathcal F$, including the empty set. The law of $x$ is $\mu$. Define
$$
 \chi_S(x)=(-1)^{\sum_{i\in S}x_i},\qquad
 c_\mu(S)=\sum_x\mu(x)\chi_S(x).
$$
On a menu $A$, the probability of result $y$ is
$$
 \mu_A(y)=2^{-|A|}\sum_{S\subseteq A}(-1)^{\sum_{i\in S}y_i}c_\mu(S).
$$
Indeed multiplying out $\prod_{i\in A}(1+(-1)^{x_i+y_i})/2$ gives the indicator of that result. Conversely the marginal directly gives every displayed moment. Equality of all reports is therefore exactly equality of the moments in $\mathcal F$. Distinct characters are orthogonal by flipping a coordinate in their symmetric difference. Hence the rank of the linear map on signed masses is $|\mathcal F|$ and its kernel has dimension $2^m-|\mathcal F|$.

If a policy chooses later questions using earlier replies, fix a terminal path and the random seed of the policy. Its event is a cylinder on the union read along that path. Thus adaptive policies add no statistical rank when every such union can also be queried as a fixed sequence. They can reduce worst-case cost on a promised family. Those statements have different quantifiers.

## 2. An exact minimum and equality classification

Assume there exists a missing coordinate set and define $d=\min\{|S|:S\notin\mathcal F\}$. A signed nonzero difference $\nu$ annihilating the experiment has at least $2^{d-1}$ positive and at least $2^{d-1}$ negative atoms. Both bounds hold simultaneously with equality on the unrestricted cube. If no set is missing the previous inversion recovers the whole law.

**Proof.** Choose a smallest set $D$ with $c_\nu(D)\ne0$. Write $l=|D|\ge d$. All proper submoments on $D$ vanish by minimality. Inversion leaves
$$
 \nu_D(y)=2^{-l}c_\nu(D)(-1)^{\sum y_i}.
$$
Each of the $2^l$ disjoint fibres must contain an atom with its prescribed sign. Half are positive and half negative. Conversely fix every coordinate outside a smallest missing set and give the even and odd strings on that set equal mass within their respective parity classes. Every allowed menu misses a free bit. Flipping that bit identifies the two projected laws. This proves sharpness, including the two separate support bounds.

**Rigidity at equality.** Suppose the total support is exactly $2^d$. Then $l=d$, and over each string on $D$ there is precisely one atom. Their absolute masses agree. Use signs $z_i=(-1)^{x_i}$ on $D$. Every outside coordinate sign is a function $f(z)$ taking values in $\{-1,1\}$. For $U\subseteq D$ of size at least two, the moment involving this coordinate and $D\setminus U$ has degree at most $d-1$. It vanishes, so
$$
 0=\sum_z \left(\prod_{i\in D}z_i\right) f(z)
          \prod_{i\in D\setminus U}z_i=\sum_z f(z)\prod_{i\in U}z_i.
$$
All coefficients of degree two and above vanish. Write $f=a_0+\sum_i a_i z_i$. Comparing linear and quadratic terms of $f^2=1$ gives $a_0a_i=0$ and $a_ia_j=0$ for distinct indices. Exactly one coefficient is nonzero and equals $1$ or $-1$. Thus each coordinate is fixed or copies one free bit, possibly complemented.

Partition the nonconstant coordinates into $d$ groups according to the bit copied. A joint menu sees the parity distinction precisely if it contains a representative of every group. Such a menu decodes all the free bits. Any other menu permits a free-bit flip preserving every measured value. Hence the classification is exact in both directions. It applies to a restricted domain as a necessary equality condition, with attainment only when the indicated cube lies in that domain. It describes the signed difference after common mass is canceled.

## 3. What this says about actual generators

For ordinary membership tests of depth $t$, $d=t+1$ if the ambient cube has that many coordinates. Equality demands $t+1$ independent choices. In a fixed-weight family each choice must replace equally many zeros and ones, because switching it cannot change weight. On weight $t+1$ this forces one disjoint pair per choice, one selected from each. There is no room for any fixed selected coordinate.

The family studied at O062 is more restrictive still. A candidate origin must be a basis of binary charges that generates the population by positive thirds. For clarity, suppose there were a size-$2^k$ equality cube of $k$-element bases in a $k$-dimensional binary space. Choose one transversal as the identity matrix, and write the other choices as columns of $A$. Each principal minor of $A$ must be one, since replacing precisely those identity columns yields a basis. Thus the diagonal is one. Draw an arrow $j\to i$ for a nonzero off-diagonal entry $A_{ij}$. A shortest directed cycle would have no additional internal arrows, since any chord shortens it. Its principal block has just the identity and the cycle contributing to the determinant, which cancel over the binary field. Therefore the digraph is acyclic. A sink column equals its own identity column. That contradicts distinct alternative constituents in an extensional vector population.

This rules out the elementary cube. It alone does **not** prove the next possible size. The stronger support-gap argument and the matching list of 384 actual origins are in [the eight-question proof](../Derivations/Eight.md). At $k=8$ the unrestricted floor is 256 atoms, the restricted floor is 384. A pair of laws supported on at most 191 origins each cannot collide through seven tests. The [signed trade check](support.log) gives 192 origins of each sign, with all 1,440 attained degree-seven subsets balanced and all 384 degree-eight subsets separated. Thus the equal per-law support threshold is sharp.

## 4. Exact sparse recovery from repeated cuts

For X025–X039 the variables are the edges of a graph on $k$ labeled roles. The full arbitrary graph is physically realized by the [restoration construction](../Derivations/Cuts.md). Compare a fixed origin with the same latent restoration under $t$ unrestricted bipartitions. The side words assign $q=2^t$ colors. The observable subsets are exactly the $q$-colorable edge sets. Indeed different words separate an edge, and conversely write any proper coloring in $t$ bits. Repeating a cut if necessary is permitted.

If $q\ge k$ there is no invisible difference. For $1\le q<k$ a smallest invisible edge set has
$$d_t=\binom{q+1}2$$
edges and consists of a clique on $q+1$ vertices. To see this, pass to a vertex-minimal non-$q$-colorable subgraph. Every vertex has degree at least $q$ or we could extend the coloring of its deletion. There are at least $q+1$ vertices. Summing degrees gives the claim and forces the clique at equality.

Thus **all laws of support at most $M$ are uniquely determined by the family of $t$-cut experiments exactly when**
$$q\ge k\quad\text{or}\quad M<2^{\binom{q+1}2-1}.$$
This is identifiability from exact distributions over many runs. It makes no claim about decoding a single draw from a single short transcript or about numerical conditioning.

For $t\ge1$, equality in the minimum combined support forces a particularly strong form. In the classification above, each transversal of the free-bit groups is a missing set of size $d_t$, and hence a clique edge set. Two distinct complete graphs of the same order $q+1\ge3$ cannot differ by replacement of just one edge, since dropping a vertex loses at least two edges. So a group cannot have an alternative representative. Each free coordinate occurs once. **Every smallest collision is a parity split on one actual clique with all other edges frozen.** Complementing a free bit only exchanges the parity names.

| Cuts per preparation on eleven roles | Smallest missing graph | Minimum atoms per law in a disjoint collision | Largest universally identifiable support |
|---:|---|---:|---:|
| 1 | triangle | 4 | 3 |
| 2 | five-clique | 512 | 511 |
| 3 | nine-clique | 34,359,738,368 | 34,359,738,367 |
| 4 | none | impossible | all laws |

For three cuts the exponent is $36-1=35$. Thus the entire known range of the minimum covering problem, from $2^{30}$ through $3\cdot2^{29}$, lies below this threshold. Three-cut laws suffice to reconstruct any candidate of those sizes as a distribution. Uniform row multiplicities or the total number of rows must be specified separately if absolute counts are wanted.

## 5. Conditioning on a common reference saves another cut

Suppose a single fixed allowed menu $A$ has at most $L$ possible hidden rows in each positive-probability fibre of each competing law. Equality of joint laws of $A$ and subsequent tests gives the same $A$-mass, and after division gives the same conditional laws in that fibre. Apply the sparse theorem to the still unknown coordinates. If those remaining experiments identify supports up to $L$, then the whole law is identified by gluing the conditionals with their common masses.

In particular take a balanced five-versus-six cut of eleven roles. Its 30 reported bits leave the two disjoint internal graphs undetermined. A second arbitrary cut gives any chosen internal cut on each side simultaneously. The least missing subset there is still a triangle. Hence at most three distinct hidden rows per anchor answer suffice for two-cut identifiability. At multiplicity one a direct reconstruction works. For every anchor word of positive mass use the joint distribution with a cut crossing an unobserved edge. Its conditional law is a point mass. Repeat for all unobserved edges and attach the recovered row to the anchor mass. This needs only three fixed further partitions across **different runs** with that anchor, since three-bit labels separate the roles inside both parts.

Four rows per anchor answer already allow a counterexample without further constraints. Freeze everything except a triangle inside the six-role side and use the even and odd laws. The anchor is constant and one subsequent cut cannot see the parity. This counterexample addresses experiments **required to include that anchor**. Two unrestricted cuts would distinguish it. It is not a sharp covering menu.

The X039 question instead prescribes equal counts or coverage on all required projections, possibly at multiplicity one. Neither the clique trades nor the sparse decoding theorem constructs a minimum covering menu. In particular the odd-triangle obstruction for an extremal menu and the charged switches at high multiplicity retain their original hypotheses. No resolution of the open eleven-role covering number is asserted here.

## 6. Why this reaches quantum and probabilistic records

Under independent binary flip probability $\epsilon<1/2$ each observed character of size $j$ is multiplied by $(1-2\epsilon)^j$. The map on each marginal remains invertible, so all exact statements above persist. The variance of the unbiased estimator of a character mean $c$ from $N$ such samples, using each required edge once, is $((1-2\epsilon)^{-2j}-c^2)/N$. Exact visibility and a useful sample size separate dramatically. For more general noise require an injective channel on the relevant signed marginal space. Correct one-coordinate noise rates alone do not suffice.

The experiment with fixed hidden row $x$ is linear in its preparation. If every experiment factors through one quantum carrier of dimension $D$, each transcript is a trace pairing with a Hermitian effect, so the full linear rank is at most $D^2$. For a classical alphabet it is at most $D$. These are linear lower bounds. With noiseless outcomes and every coordinate readable, any two distinct rows differ on a deterministic test. The corresponding quantum states have orthogonal supports, forcing $D$ at least the number of rows. For positive noise the orthogonality implication fails. B006–B016 examine that positive realization gap. J001–J005 address the distinct issue of preserving the algebra through one shared decoder.

The records can therefore have low interrogation depth for sparse laws, high exact storage cost for individual starts and extreme sensitivity to small noise, all at once. The differences are predicted by the model before any coding construction is chosen.
