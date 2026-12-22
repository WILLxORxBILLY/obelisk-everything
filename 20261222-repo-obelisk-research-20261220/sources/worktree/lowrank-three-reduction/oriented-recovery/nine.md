# The Nine Signals Theorem

There is a continuous sphere of **noncommuting** reservoirs with both spectra $(.47,.018,.010,.002)$ and fixed leading eigenlines for which the exact minimum is nine fixed signal matrices. A label selects a fixed laboratory matrix. A successful selection at $X$ requires $L_c(G,X)\succeq0$ and $p(G)\le0$. The tests allow arbitrary even Hermitian matrices. Arbitrary reattachment of a matrix to the input eigenbasis would supply additional information.

[Interactive sphere](index.html) · [Nine directions](Hull.svg) · [Exclusion curve](Obstruction.svg)

### Family

For an ordered list $l$ write $T_n(l)$ for the eight-dimensional operator with value $l_4$ at 0,1 and $l_1$ at 6,7. On each ordered pair $(4,2),(5,3)$ use
$$ (l_2+l_3)I/2+(l_2-l_3)n\cdot\sigma/2,\qquad n\in S^2,$$
where the Pauli matrices have their usual $x,y,z$ order. Put $p_*=(.47,.018,.010,.002)$, $X(n)=T_n(\log p_*)$. Simultaneous SU(2) rotation of these two copies on signal and reservoir fixes $H$ and rotates $n$ by any desired spatial rotation. See [the generator checks](rigidity.py).

Let $W$ rotate the plane $(0,3)$ by angle $2\arctan(10^{-6})$, fixing all other indices. Use the normalized fields $X'(n)=WX(n)W^*$. In the common spin frame the leading odd line 7 corresponds to the even line 0. The line 0 is no longer an eigenline of the even block because $W^*|0\rangle$ mixes the simple coldest eigenline with a nonzero vector orthogonal to it. Hence the two identified blocks fail to commute, equivalently $[B,\Theta B]\ne0$ for $B=e^{X'}$ under charge conjugation. The leading lines 6 and 7 remain fixed. Centering the three even cold levels, of spread $\ln 9$, gives
$$\|X'(n)-X(n)\|\le(\ln9)\|W-I\|<\eta=.0000044.$$
This uniform charge will be paid on **both** sides of the argument.

### A decoder with nine outputs

At the north pole choose
$$10^6 G=\operatorname{diag}(-1929935,-1929935,-2090905,-2090905,-2073045,-2073045,-2249474,-2249474).$$
The [integer and interval checks](sphere.py) give $p(G)<-.00002061508$. The slack passes at $C$ on the meridian $n=(-b,0,a)$ for
$$ (a,b)=(1-t^2,2t)/(1+t^2),\qquad 0\le t\le .425.$$
Split into 85 intervals $[l,r]$ of width $.005$. The endpoints and the tangent intersection $(1-lr,l+r)/(1+lr)$ enclose each circular arc in a triangle. Slack is affine in these two coordinates, so 171 tests suffice. Entrywise logarithmic field rounding error is bounded by $10^{-11}$. Subtracting eight such units on the diagonal pays its operator norm. Fraction-free elimination checks strictly positive pivots on each connected component. The axial phase stabilizer fixes $G$, hence the full cap $n_z\ge .696$ passes.

Use the [rational centers](cover.py) recovered from [the proposed directions](orient.txt) by stereographic rounding. Enumerating all triples gives fourteen supporting facets, each with strictly positive distance from the origin on its inner side and squared distance at least $.4846628902>.696^2$. Thus the hull contains the ball of radius $.696$ and the largest inner product with $n$ is at least $.696$. Select that center, rotate $G$ from north to it, and add $\eta I$. This leaves saving above $.00001621508$ on the perturbed family. The [sample decoder](samples.py) gives the matrices explicitly.

### Why any one output occupies a small cap

Let $S$ be the directions accepting a single signal, enlarged to its closure by continuity. For a mixture of tests at possibly different normalized fields, slacks and Gibbs imply
$$ p(G)\ge S_{\rm vN}(\bar A)+\sum_i w_i[\operatorname{Tr} B_i X'_i-c(3-\langle H\rangle_i)]. \tag{1}$$
This is the necessity argument of the [Eight Tests Theorem](base/budget.md) with the **full** mean marginal. Off-diagonal signal entries cannot evade (1). No claim is made that the eight-atom diagonal bound holds unchanged for unrestricted signals.

Take the three sparse integer vectors in the last three lines of [span2.txt](span2.txt), using basis index $8i+j$. Sum their outer products and normalize by $N=99999999450104$. Each vector has definite total parity. For this state write $A,B$ for its marginals, $q$ for the diagonal of $A$, and $h=\langle H\rangle=147486115258164/N$. The only possible off-diagonal entries of $A$ are the two transverse pairs and adjoints. [sphere.py](sphere.py) checks these identities directly.

Let $t$ be the norm of the point closest to zero in $\operatorname{conv} S$. For $t>0$ choose coordinates with this point at $t e_z$. A convex combination representing it uses only directions at latitude $n_z=t$, since the nearest-point plane supports the hull. For each such direction use a rotated copy of the integer state, starting from $(-\sqrt{1-t^2},0,t)$ and rotating about $z$, then rotate the coordinates back. The transverse components cancel. The mean signal marginal is unitarily equivalent to $\operatorname{diag}q$. Hopping and the unperturbed field expectation are unchanged by each simultaneous rotation. The perturbation costs at most $\eta$ irrespective of its orientation.

If $t=0$, start at $(-1,0,0)$ and average the state with its rotation by $\pi$ about that axis. The two signal Bloch vectors now lie on that axis. Rotate to each direction in a zero-mean combination. The averaged signal is scalar within each of the two pairs with their original traces, and unchanged elsewhere. Its entropy is at least $H(q)$ by concavity. This deals with a hull containing the origin in its interior as well as on its boundary.

In either case (1) yields
$$ p(G)\ge H(q)+\operatorname{Tr} B X(-\sqrt{1-t^2},0,t)-c(3-h)-\eta.$$
Before subtracting $\eta$ the expression is affine in $t,\sqrt{1-t^2}$ with **positive** coefficient for the square root. Concavity bounds it below on $[0,.677]$ by the smaller endpoint. The two [outward enclosures](sphere.txt) have lower endpoints above $.00094007343$ and $.00001326847$. This contradicts $p(G)\le0$. Therefore $t>.677$ and the nearest-point normal puts the entire label inside one cap $n\cdot u>.677$.

## The Weighted Triangle Theorem

Eight open caps $n\cdot u>.677$ cannot cover the unit sphere. Here is a self-contained certificate independent of a tabulated spherical optimum.

If a cover existed, pad to eight centers and perturb to general position, using the positive uniform margin on the compact sphere. The hull contains the origin in its interior, has all eight points as vertices by strict convexity, and has twelve triangular faces by Euler's formula. Every supporting face has plane distance $q>.677$. Radial images tile the sphere. For a face, let $z_i$ be half the circular gap between the other two vertices around its plane circle, taking the arc missing vertex $i$. They sum to $\pi$. Set
$$ A(q,z)=\operatorname{atan2}(q\sin z,\cos z)\in[0,\pi].$$
The spherical interior angle at $i$ is $\beta_i=\pi-A(q,z_j)-A(q,z_k)$. Indeed, in tangent coordinates pointing toward the face normal and along the azimuth, the direction to the next point has components proportional to $(q\sin z,\cos z)$ and the previous point reverses the azimuth convention. Their signed difference gives the formula since the two gaps sum to at most $\pi$ and $A(q,\pi-z)=\pi-A(q,z)$. This includes obtuse configurations.

For degrees $d=3,\ldots,7$ set $w_d=(1408,1594,1000,858,773)$ respectively. For every face,
$$\sum_{i=1}^3 w_{d_i}(\beta_i-2\pi/d_i)-8590(2/3-\sum_i1/d_i)<0. \tag{2}$$
Summing gives zero, a contradiction. Indeed the angles around each vertex sum to $2\pi$ and $12\cdot 2/3=8$.

To verify (2), [cover.py](cover.py) divides it by 1000. On 34 radii from $.677$ to 1 with spacing at most $.01$ and the triangular lattice of 24,531 gap triples in units $\pi/220$, it checks all 35 sorted degree triples, allowing all assignments of gaps. Lower round each $A$ in $10^{-8}$ units and upper round the constant part. The worst upper score after normalization is $-.00551832274$ at degrees $(4,4,5)$. The integer sums stay below $10^{13}$ in magnitude. Direct differentiation gives
$$ |A_{zz}|\le(1-q^2)/q^3<3,\qquad |A_{qq}|\le1/q^2<3.$$
Triangulate the gap simplex by the grid lines of each coordinate. On each elementary triangle a gap coordinate takes at most two consecutive lattice values at the vertices. Therefore barycentric interpolation of each univariate term incurs its ordinary chord error. Interpolate linearly in $q$ as well. The total absolute coefficient is below 10 after normalization, so the total error is bounded by
$$ (10\cdot3/8)((\pi/220)^2+.01^2)<.0012.$$
This proves strict negativity throughout. Together with the quantum cap obstruction it excludes all eight-output rules.

## The Four Signals Theorem

On any great circle of the same family, four labels suffice by placing centers a quarter-turn apart since $\cos(\pi/4)>.696$. For necessity take seven directions on that circle with half-angle tangents $0,.48,1.25,4.4,-4.4,-1.25,-.48$ in order. [circle.py](circle.py) checks that nonneighbors have dot product at most $-1/5$. Their midpoint has norm at most $\sqrt{.4}<.677$. One label thus serves at most two of the seven. This proves the minimum four, including after the fixed noncommuting perturbation.

