# 07 · Which invariant selects the ten words?

[Global proof](../../residual/README.md) · [Angular identity](../../geometry/README.md#the-fixed-spectrum-gap-identity-and-uniqueness) · [Native frames](../../frames/README.md) · [Moment checks](check.py) · [Lean](Planes.lean)

After the global certificate fixes the spectrum, the relevant invariant is incidence of two-planes. The symmetric-square defect is exactly a distance of the second moment from a six-vertex incidence formula, even for arbitrary orientations. We classify its entire zero set at the level of moments and show how the additional contact conditions force a single signed frame.

## From two pairs to planes

For the [binary comparison](../../frames/README.md) on two silent pairs, the Gram matrix of k pairwise comparing profiles has rank k for even k and k−1 for odd k. Hence the maximum is five. At five the sum is zero and any four form a basis. Given such a clique $v_1,\ldots,v_5$, label all fifteen nonzero profiles by edges of the complete graph on vertices 0 through 5,
$$
 0i=v_i,\qquad ij=v_i+v_j\quad(1\le i<j\le5).
$$
Two distinct edges compare to one precisely when they meet. Intersecting edges without a common vertex lie in a triangle. Thus the six stars are exactly the maximum frames. Turning by an edge fixes it and disjoint edges, sending each other edge to the third side of its triangle. This is the transposition of the endpoints. The actors generate all vertex permutations. The Pauli lift implements a turn up to signs by conjugation with $(I+iP)/\sqrt2$ for actor reflection P. These signs preserve signed uniform laws.

This extends to every traceless Hermitian involution on $\mathbb C^4$. Take five lifted anticommuting generators $\Gamma_i$ and send an orthonormal basis of real bivectors to
$$
 H(e_0\wedge e_i)=\Gamma_i,\qquad H(e_i\wedge e_j)=-i\Gamma_i\Gamma_j .
$$
The trace inner product divided by four makes this an isometry onto traceless Hermitians. Products of distinct generators over nonempty proper subsets have zero trace by conjugation with a generator. The first four generate the matrix algebra by orthogonality of their sixteen products. Hence the product of all five is scalar, of sign ±1. Conjugation by $\exp(-i\theta H(e_a\wedge e_b)/2)$ implements the coordinate rotation taking $e_a$ towards $e_b$. Differentiate on basis edges, using $[-i H_{ab}/2,H_{ac}]=H_{bc}$ for distinct indices and zero commutators on disjoint edges. These rotations generate SO(6).

Bring a bivector to real skew block form by an oriented orthogonal basis change with signed coefficients. The three blocks have commuting involutive lifts and products of two are up to sign the remaining lift. Squaring shows $H(\alpha)^2=I$ exactly when $\alpha$ is a unit simple bivector, an oriented two-plane with unit area. For two such planes set
$$
 c=\langle\alpha,\beta\rangle,\quad z=|\alpha\wedge\beta|^2,\quad
 P_\alpha=\text{orthogonal projection onto the plane of }\alpha .
$$
Rotate $\alpha$ to $e_0\wedge e_1$. In the anticommutator divided by two, meeting edges vanish, the identical edge gives $cI$, and the remaining term is the lift of the Hodge dual of the projection of $\beta$ onto the four other coordinates, up to one global sign. This follows by ordering the five-generator product. That projection and its dual are simple or zero, with squared norm z. Thus the two cosines in the block decomposition are $c\pm\sqrt z$. Also $z=1-\operatorname{tr}P_\alpha P_\beta+c^2$ by taking the determinant of the compression of $I-P_\alpha$ to the second plane.

## Classification of the symmetric-square constraint

For any probability on these planes put
$$
 C=\mathbb E|\alpha\rangle\langle\alpha|,\quad R=\mathbb E P_\alpha,\quad A=(R-I/5)/4,
 \quad L_A(x\wedge y)=Ax\wedge y+x\wedge Ay .
$$
Use Hilbert–Schmidt norms and independent copies. Then
$$
 \boxed{\|\mathbb E\operatorname{Sym}^2 U-I/5\|^2=16\|C-L_A\|^2.}
$$
The left is the mean of $16c^2+8/5-4\operatorname{tr}P_\alpha P_\beta$ by the symmetric-square trace formula with the two cosines above. For symmetric B, $\langle C,L_B\rangle=\operatorname{tr}RB$ by evaluation on a simple bivector. Diagonalizing A gives $\langle L_A,L_B\rangle=\operatorname{tr}((4A+\operatorname{tr}(A)I)B)=\operatorname{tr}RB$. Thus $L_A$ is the orthogonal projection of C onto this linear space, with $\|L_A\|^2=(\|R\|^2-2/5)/4$. Substitution proves the claim.

In an eigenbasis of A the zero-defect moments are **exactly**
$$
 C_{ij,ij}=a_i+a_j,\qquad C_{ij,kl}=0\quad(ij\ne kl),\qquad
 \sum a_i=1/5,\quad a_i+a_j\ge0\ (i\ne j).
$$
Every such moment is realized by putting these probabilities on coordinate edges with fair signs. The original law need not be discrete. In any fixed diagonal basis there are twelve extreme vectors.

* Six stars give mass $1/5$ to each edge at one vertex. Their a vectors have one entry $1/5$ and five zeros.
* Six complements give mass $1/10$ to the ten edges avoiding one vertex. Their a vectors have one entry $-1/20$ and five entries $1/20$.

For nonnegative a use star weights $5a_i$. If $a_i<0$, use complement weight $-20a_i$ at i and star weights $5(a_j+a_i)$ elsewhere. These are nonnegative, sum to one and reconstruct a. The zeros of each displayed vertex force uniqueness there by the triangle equations for a star and the five incident equations for a complement. The [enumeration](check.log) checks all 3,003 possible sets of five active constraints. On coordinate axes the centered Gram matrix is $16(I-E(E^tE)^{-1}E^t)$ for the edge-vertex incidence E. Its kernel is precisely the six-dimensional incidence space.

## Why the contact condition matters

Set $\epsilon=\|C-L_A\|$, $q=\mathbb E z$. From the identities above,
$$
 q=1-\|R\|^2+\|C\|^2=3/5-3\|L_A\|^2+\epsilon^2 .
$$
At $\epsilon=q=0$ the squared norm of $L_A$ is $1/5$. This is the maximum in the polytope, reached only by stars since the complement norm squared is $1/10$ and the squared norm is strictly convex. Conversely each star has both defects zero. A complement has zero Gram defect and $q=3/10$.

For word spectra use the [exact angular identity](../../geometry/README.md#the-fixed-spectrum-gap-identity-and-uniqueness) with $G=256(S+T/8)-34/5$. Its pair remainder dominates $4(c_1-c_2)^2=16z$. For nonnegative cosines this follows from the first square. For two nonpositive cosines with absolute sum B use $|c_1-c_2|\le\min(B,2-B)$. For opposite signs $p,-b$ subtract $4(p+b)^2$ to leave $2p^2+4b(3-3b)$ (or a larger value). Consequently
$$
 \boxed{G\ge 6\|\mathbb EU\|^2+32\epsilon^2+16q.}
$$
Equality at zero fixes one star. Its second moment forces almost every plane to contain the center line, since projecting the second moment onto its orthogonal bivectors gives zero. Within that star the lifted unit vectors have isotropic second moment. Zero pair remainder excludes inner products in $(-1,0)$ on the support by continuity. Mean zero now forces every support direction to have an antipodal atom, since the inner product near the direction is positive. Testing against both signs makes distinct axes orthogonal. Isotropy forces five axes with total mass $1/5$ each, and mean zero halves each mass. Conversely these ten satisfy all conditions. The pair remainder cannot be discarded even with isotropy and zero mean, as the uniform sphere in the same star shows.

## A direction estimate and a dimension obstruction

The preceding proof gives an explicit approximate result on the word orbit. Write $Z=1+15\epsilon$. The adjusted moment $C'=(L_A+\epsilon I)/Z$ is positive semidefinite since $C\ge0$ and the operator norm of the difference is at most $\epsilon$. It belongs to the polytope after diagonalization. Its contraction is $R'=(R+5\epsilon I)/Z$. The inner product of $C'$ with any complement is at most $1/10$ by nonnegative diagonal entries of total one. The largest star inner product is $\lambda_{\max}(R')/5$. Taking the inner product against its own convex decomposition proves
$$
 b=\|C'\|^2=\frac{1/5+(\epsilon^2-q)/3+2\epsilon+15\epsilon^2}{Z^2}>1/10
 \quad\Longrightarrow\quad
 1-\lambda_{\max}(R)\le 1+5\epsilon-5Zb.
$$
The left measures the least mean squared distance from a fixed unit vector to the random plane. The [spectral estimate](../../residual/README.md) precedes this result. This directional bound applies on the exact spectrum. Applying it directly to an arbitrary split spectrum would require another comparison.

In complex dimension d, take k pairwise anticommuting traceless involutions with equal unsigned masses. The symmetric-square diagonal inner product is $d(d+1)/2$ and the off-diagonal one is $-d/2$. Its averaged squared defect from the scalar $I/(d+1)$ is exactly
$$
 \frac{d(d+2)(d+1-k)}{2k(d+1)}.
$$
The symmetric-square condition is compatible with a maximum frame precisely at $k=d+1$. Repeatedly putting the first two anticommuting axes into $Z\otimes I,X\otimes I$ forces each later one to be $Y\otimes H$ on half the dimension. This gives maximum $k=2\nu_2(d)+1$ for even d by iteration and the matching Pauli construction. Only d=2 and 4 qualify. For d=4 the rank coincidence is accompanied by the above six-vertex representation. Failure to reach a lower bound alone says nothing about optimality. [Report 08](../higher/README.md) gives actual counterexamples.

This strengthens the [original fixed-spectrum calculation](https://github.com/WILLxORxBILLY/obelisk-everything/blob/af428fa80610b086ee44f6834c107fb2fcb6ddfc/finster-20261230/FORCED.md) with an incidence classification. The [finite positive kernel](../../kernel/README.md) and [global comparison](../../residual/proof/README.md) supply the spectral reduction at the stipulated objective. No turn, complex lift, clock, cost or budget is forced by the bare alternating form.

## Checks

Run `python3 -B check.py` with B exported as in [REPLAY](../../../REPLAY.md). It reads the actual [native outputs](../../frames/Stars.obl), reverses each judgment individually, reconstructs the edges and computes the complex Gram matrix by exact arithmetic. [Axes](axes.csv) · [Extreme points](extreme.csv). Run `lean -j1 Planes.lean` with Mathlib 4.36.0. [Axioms](lean.log). The plane representation, measure proof and convex classification are written arguments.
