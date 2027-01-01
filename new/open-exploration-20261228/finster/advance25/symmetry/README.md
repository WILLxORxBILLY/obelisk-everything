# 163 · Exact optimizer for a whole interval with no preferred word frame

[Symmetry-breaking law 159](../birth/README.md) · [Resampling test 162](../Reuse.md) · [Insertion contacts 156](../slope/README.md) · [Contact rigidity 17](../../support/split/README.md) · [Clifford rotations](../../structure/planes/README.md)

Use the original iid budget problem with C1. Fix W and let G be all determinant-one signed permutation matrices of its five axes, acting on matrices by Clifford conjugation. Write U for the uniform law on all 32 sign sites of 159. Impose just **invariance of the population under G**. There is $\epsilon>0$ such that for every $0\le p<\epsilon$ the unique optimizer in this class at budget
$$
 B(p)=9/80+9p/10+1321p^2/320
$$
is exactly $\nu_p=(1-p)W+pU$. Its action is
$$
 S(p)=1/80-p/40+41p^2/1280.
$$
In particular at small positive excess it has exactly 42 atoms. Every spectrum, splitting, radius, trace and orientation is initially allowed. Invariance is a restriction on the law, not on pair interactions. This is an existential interval with explicit parameterization and no certified numerical width.

At $B=B_0+\delta$ the cost of insisting on this symmetry, relative to the **unrestricted** optimum, is
$$
 J_G(B)-J(B)=\frac{25625}{1562976}\delta^2+o(\delta^2)>0 .
$$
It is smaller in order than resampling the already translated 26-site optimizers of 162. Optimizing within the symmetric class and averaging symmetry-broken optimizers give different outcomes. The symmetric law automatically satisfies C2 and fixed trace, so the exact curve is also the symmetric optimum in those two problems.

## 1. Pinned limit

The balanced pair formulas in 159 give the displayed values directly. The U self averages are $S=5/256,T=329/64$ by the diagonal probability $1/32$. Both cross prices are constant on all W-cube pairs. At p close to zero take
$$
 k(p)=-S'(p)/B'(p)=\frac{16-41p}{576+5284p}>0 .
$$
Thus $k(0)=1/36$. For this fixed k the quadratic $S(q)+kB(q)$ has its strict minimum at $q=p$. This concerns all q on the mixture segment.

Consider any sequence $p\downarrow0$ and G-invariant laws with $T\le B(p)$ and $S\le S(p)$. By 159 §1 they converge subsequentially to a unitary copy of W with no second moment loss. Only W itself is possible. Indeed the five-dimensional span of its centered support is invariant. Under the diagonal even flips the five vector and ten bivector coordinate lines have pairwise distinct nontrivial characters (singletons and pairs modulo complements). Averaging against each character projects onto the corresponding line. The coordinate permutations, completed with a sign change if needed, are transitive within each grade. Thus the span is the original vector five-space. Any vector there with j nonzero coordinates, $1\le j<5$, has orbit size at least $\binom5j2^j$ since an unused sign can correct the determinant. For $j=5$ the orbit has at least 16 points. Only axis vectors can lie in a ten-element invariant set, giving W. The same action is transitive on the 32 cube signs (one can choose the parity of the permutation before adjusting signs).

Apply the trace-square weighting of 159, which preserves G. The normalized trace-four law tends to W. It suffices to bound its price $V_k=S+kT$ below by $V_k(\nu_p)$ for $k=k(p)$ along every such sequence. Discarding nonpositive traces and multiplying by $M^2\ge1$ preserves the lower bound and forces trace one at equality.

## 2. The core becomes linearly rigid

Use $C=(288/5)V_{1/36}$ at trace-four sites. Fix sufficiently small equal balls about the ten words. Let $\rho$ be any G-invariant conditional law there, and let e be the mean distance from the corresponding word. Then for all k close to $1/36$
$$
 V_k(\rho)-V_k(W)\ \ge\ c e
 \tag{1}
$$
with a uniform $c>0$. This is the stronger estimate made possible by the symmetry. Here and below the other arguments of a bilinear price are independent draws.

In fact each label has weight $1/10$. Sample one displacement $R_i$ per label independently. The conditional mean tuple $\bar R_i$ is equivariant. The stabilizer of a single signed axis contains all even flips of the remaining four coordinates. These fix only the axial direction in the traceless space, since each other vector or bivector changes sign under some such flip. By transitivity $\bar R_i=b\Gamma(v_i)$ for a common scalar b.

The derivative of the atomic C at the word tuple dominates $c_1\|\mathcal A R\|$ by 17 §1 with $\theta=3/8$. It has a uniform little-o remainder in the tuple norm by the contact expansion and compactness of the unit sphere. On a radial mean tuple every orthogonal edge has $(H^2-D)'=-8b$, so the joint compression map is injective on that line by the trace derivative of 17 §3. Therefore
$$
 \|\bar R\|\le K\|\mathcal A\bar R\|\le K E\|\mathcal A R\|.
$$
Replacing just one vertex by an independent copy and using one-site injectivity (156a) shows $E\|R_i-\bar R_i\|\le E\|R_i-R_i'\|\le K' E\|\mathcal A R\|$ as well. This controls the full first moment by the joint linear term. The expectation of the atomic price and the true cloud price differ only on self rows, by at most a constant times ball radius times e using the smooth self expansion. Shrinking the balls absorbs this and the little-o error. Finally $|T(\rho)-T(W)|\le K''e$ by the same expansions (the squared mean modulus differs from the determinant by order of displacement). This proves (1) uniformly in k.

## 3. The cube and distant sites cannot lower the cost

In equally small balls at the 32 cube sites a G-invariant conditional law $\xi$ has uniform label weights. Write f for its average distance to its site. Then
$$
 V_k(\rho,\xi)-V_k(W,U)\ge c'f-Ke,\qquad
 V_k(\xi)-V_k(U)\ge -K f .
$$
For the first bound use the strictly positive one-probe linear floor at the cube in 156a. Its simultaneous expansion changes at most linearly in word displacement plus a uniformly small multiple of both displacements, as in 159 §1. The T variation has absolute bound $O(e+f)$. For the second bound all off-diagonal cube pairs have $H^2\le D$, including antipodes. The determinant baseline for $V_k$ is smooth there and exact at those pairs, by nonnegative variance and the arithmetic-geometric mean inequality. The diagonal cube price is smooth near each self pair by the definite eigenspace argument in 156a (the two squared eigenvalues are distinct). This gives the claimed one-sided linear bound.

If the law in the union of balls is $\chi=(1-q)\rho+q\xi$, then $q\to0$. Its excess over $\nu_q$ is at least
$$
 ((1-q)^2 c-2Kq(1-q))e+
 (2q(1-q)c'-Kq^2)f .
$$
It is nonnegative and equality forces the occupied clouds to be exact sites. By §1 its price is thus at least $V_k(\nu_p)$ with equality only at that mixture.

Any remaining mass r outside the fixed balls tends to zero. Against $\chi$ its pointwise price exceeds $V_k(\nu_p)$ by at least a fixed multiple of $1+\|Y\|^2$ for sufficiently late sequence elements, by the global gap of 156a, compact core convergence, homogeneous normalization and $k\to1/36$. Its self price is nonnegative, so the positive cross term strictly dominates a possible loss $r^2 V_k(\nu_p)$ whenever $r>0$ is small. This proves the desired bound along every sequence. A violating sequence would contradict it, proving existence of the interval. Since the budget is attained and k is positive, equality for S forces price equality. Substitution in the exact curve gives curvature $4225/23328$, yielding the stated difference by 159.

[Exact group and pair check](check.py) · [Output](check.log). The check enumerates the group, signs and pair formulas and verifies the tangent and curvature identities. The uniform cloud inequalities and compactness proof above are analytic.
