# A mixed projection obstruction

[Local integer calculus](README.md) · [Projection rank theorem](../../price25/derivative/PROBES.md)

## Interface

On two axes with respectively k and l sites, use independent six-cell inputs, an arbitrary free affine correction, and n normalized product gates. Collect at gate i the two operands as the sums of two new free linear forms and two masks of earlier products. The masks are common to the two axes. Thus in $2n$ universal binary coordinates the gates and any fixed XOR of gates are one function of the free operand values. Write A,B for the two linear maps from the respective raw bit spaces to these universal coordinates. Take R to be the span of their images, $d=\dim R\le 2n$.

The required output which on the first axis equals $Q_A$ and on the other equals zero gives one universal function F satisfying
$$F(Ax)=Q_A(x)+a(x),\qquad F(By)=b(y)$$
on the two six-cell alphabets, with affine corrections a,b. The linear part of b vanishes on the entire kernel of B. Indeed every local vector in four bits is the difference of two six-cell labels and any tuple of differences can be realized independently. Thus b extends to an affine function $b'$ on R after factoring through B. Consequently
$$ Q_A(x)+a(x)+b'(Ax)=0 \quad\text{whenever}\quad Ax\in S_B=B(\Gamma^l). $$
This only uses equality on actual probe collisions.

## Sufficient condition

Suppose there is an integer weight $\lambda$ supported on $S_B$ and $0\le s\le d$ such that
$$W(z)=2^{-s}\sum_{y\in R}\lambda(y)(-1)^{z(y)}\in\mathbb Z\qquad(z\in R^*).$$
Its reduction modulo two is a polynomial of degree at most s. Its degree-s part is an alternating tensor $\Omega\in\Lambda^s R$ in the sense of top squarefree coefficients or s-fold additive polarization. Suppose there are $m=d-s$ distinct A sites with one vector $v_j$ from each corresponding image block such that
$$ \Omega\wedge v_1\wedge\cdots\wedge v_m\ne0.$$
Then **$d\ge k+s$**. In particular $s\ge 2l$ would force $2n\ge k+2l$ under this hypothesis. Exchange axes to obtain the larger lower bound when appropriate. This is a conditional obstruction. Merely knowing d or the ranks does not establish the displayed wedge condition.

## Proof

Assume $m<k$. The weighted signed score of $Q_A$ modulated by an arbitrary free shift t, using weights $\lambda(Ax)$ on top of the k-fold multiset from the [slice proof](README.md), is
$$
2^{k+s-d}\sum_{z\in R^*}u(t+A^*z)W(z)
$$
by finite character orthogonality. On its support the sign equals a free sign. Applying the same formula to the free score therefore shows
$$
2^k\mid\sum_z u(t+A^*z)W(z)
$$
for every t, because the unweighted free scores are divisible by $2^{2k}$.

Use m extra differences in t, one on each chosen A block, with local direction $t_j$ satisfying $\omega(t_j,(A^*z)_{i_j})=z(v_j)$. This is possible by nonsingularity. Express summation over z as application of $\prod_{i=1}^d(2+D_{e_i})$ at zero with $e_i$ a basis of $R^*$. Expand each difference on the product using
$$D(fg)=(Df)g+f(Dg)+(Df)(Dg).$$
Suppose c operators contribute a factor two, p differences land on u and q on W. Then $p+q\ge d-c$. Every term has divisibility exponent at least
$$
c+\left\lceil (p+m)/2\right\rceil + \max(0,q-s).
$$
The last term follows from the Fourier definition, since every difference contributes a factor of two before dividing by $2^s$. It also proves the asserted degree bound. Twice the displayed exponent is at least
$$2m+c+|q-s|+(p+q-d+c).$$
So only $c=0,q=s,p=m$ with no double hits between u and W can survive after dividing by $2^m$ modulo two. The W factor becomes the s-fold polarization of its top part, independent of z. The u factor becomes the determinant on the complementary m basis directions by the [paired derivative argument](README.md). Adding over the choices gives precisely the evaluation of $\Omega\wedge v_1\wedge\cdots\wedge v_m$ on the chosen basis. It is nonzero. This contradicts divisibility by $2^k$.

## A directly checkable instance of the premise

Push the product of the l weighted six-cell multisets forward under B. Take $s=2l$ provided $2l\le d$. Then W is the product of the local normalized free scores on $B^*z$. Each normalized score modulo two is the quadratic function $w\mapsto\mathrm{wt}(w)/2\bmod2$ on even five-cell masks. Its polar is the nonsingular dot product. Hence $\Omega$ is the exterior product of these l polar bivectors pushed to R. These top coefficients can vanish even when the image has large rank, since an alternating product with repeated identical bivectors can vanish in characteristic two. A different legal weight can matter, for example uniform weight on a whole occupied subspace of dimension $2l$.

## A separate affine support test

An occupied affine flat of dimension at least $d-k+1$ inside $S_B$ cannot meet $A(\Gamma^k)$. Otherwise its preimage is an inhabited slice of codimension at most $k-1$ on which $Q_A$ agrees with a free function. Apply the [inhabited-slice bound](../saturated/README.md). This test can work even when the flat avoids zero. To force an intersection, extend the equations of this flat to all A input coordinates. If every J of the A sites supports at most $|J|$ independent linear combinations of the equations (count the original combinations, including a zero left side), the representative argument of [§2](README.md) picks distinct sites giving independent evaluations. Each local evaluation can be taken at an actual label since the four unit vectors lie in the six-cell test after relabeling. Choosing either this label or zero independently at each selected site attains every right side. So each such B flat must admit a concentration obstruction on A.

## Exact controls

Run `python3 -IB check.py | diff -u check.log -` here. The two local polar formulas are tested at all 4,096 triples. For one full four-coordinate B block and a pair of distinct A marks the integer sum is recomputed for every ordered pair of four-bit vectors a,b. A local shift by direction 1 pairs with direction 2 since their polar is one. Thus taking $A^*t$ with the two local directions $2(t\cdot a),2(t\cdot b)$ supplies the desired marked evaluations. The determinant on the complementary two slots agrees with all 256 residues, including 136 zero controls. This tests the arithmetic identity for formal direction choices. It assumes no realization of those choices by a joint product circuit.
