# 143B · Open edges cannot replace a moving contact

[Root hypotheses, price, high-rank theorem and notation](README.md) · [Contact motion, 17](../../support/split/README.md)

**Every nonsingular site of a finite minimizing star requires a distinct nonsingular partner exactly on a clipping wall with nonzero gradient.** This holds however many other products are strictly open. The graph of such contacts has no isolated vertices on the nonsingular induced subgraph. If there are n nonsingular sites there are at least $\lceil n/2\rceil$ such undirected edges. A singular site requires an exact contact as well. This is a geometric obstruction to solving the crossing by a smooth finite critical point.

## A contact must see each strict disagreement

Fix a root u with $a=|u|^2>1$ and write
$$
 D_j(v)=(1+v\cdot u_j)^2-(|v|^2-1)g_j,\qquad
 n_j=(1+u\cdot u_j)u_j-g_j u .
$$
Thus $\nabla D_j(u)=2 n_j$. Freeze every strictly open partner at its full signed polynomial $D_j$, replace every strictly closed one by zero, and keep each exact contact clipped. Include the original linear combination of radial quadratic terms $\beta G(|v|^2-1)$. This lower bound Q on the insertion potential is exact near u. For every direction b orthogonal to the normals $n_j$ at *all* contacts, $Q(u+s b)$ is a single quadratic in s on the whole real line. Indeed each contact term has zero constant and linear coefficients, hence its positive part is the positive part of the quadratic coefficient times $s^2$. Local minimality at the interior s value zero forces that quadratic to be at least c everywhere.

Consequently if y is any other supported site with $y-u$ orthogonal to all those normals, the lower bound at y must be exact, as the actual price against the population there is c. Each old open partner must still have $D_j(y)\ge0$, and each old strictly closed partner must have $D_j(y)\le0$. In particular a strictly closed partner y is impossible in this affine space because its self discriminant is strictly positive. The observation is joint. Identical readings by every root wall imply every one of the frozen signs is consistent.

## Why a nonzero gradient is necessary

If every normal at a contact were zero, the preceding argument applies to every direction. Hence there are no strictly closed partners. At a contact with $g_j=0$ the discriminant is a square everywhere, so use its full polynomial. If $g_j>0$, the relation $n_j=0$ makes $u_j$ collinear with u. Write $u_j=s u$. Then $D_j(u)=a(1+s)^2$ forces the antipode $s=-1$ with $g_j=a-1$. There is at most one such label after merging equal points.

Let p be this antipode's weight, zero if absent. Along a line $u+t b$ with $b\perp u$ its clipped term vanishes identically. Hence the second-order coefficient of the insertion potential on the four tangent directions has trace at most
$$
 1+G-4\big((1-\beta)G-p(a-1)\big)
 \ \le\ 1+G-4\big(.86G-.235\big)<0 .
$$
Here the trace of $\sum p_j u_j u_j^\top$ is $1+G$, the radial penalty has been included, and the antipode's own row gives $4ap\le c\le.94$. The last inequality uses $G\ge1$ from 143. A negative trace contradicts local minimality. At a nonsingular wall with both $g_i,g_j>0$, vanishing of either endpoint normal is equivalent to an equal-radius antipode, so the graph statement follows. A zero normal from a singular partner cannot supply the required edge.

Finally at a singular root $a=1$, in the absence of contacts all partners are open. Along the unit sphere the first-order system is (1) of 143 with $\lambda_j=1$, $r\ge .86G$. The tangent quadratic form on a great circle has trace at most $1+G-4r<0$, again impossible. Thus an exact contact is necessary there too.

This argument applies to the supplied balanced Clifford-star model. It does not impose those equations on configurations with arbitrary splitting or remove the need to classify nonsmooth supports.
