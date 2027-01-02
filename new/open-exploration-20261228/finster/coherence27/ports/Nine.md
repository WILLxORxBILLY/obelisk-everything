# 180 · Nine calibrated contacts decide W, ten price it

[Projection and Clifford lift 07](../../structure/planes/README.md) · [Native six-star frame 175](../balanced/README.md) · [Product bound 179](README.md) · [Mask compiler](panel.py) · [Native judgments](Panel.obl) · [Tangent calculation](check.py)

## 1. Which joint information is missing?

Suppose the individual spectra of X and Y and **all** separate correlations $\tau f(X)g(Y)$ are available for each pair. One additional real scalar always suffices to recover the entire product spectrum, including singular and defective cases. Use
$$
 P=\tau(XYXY)=\tau(X^2Y^2)-\tfrac12\tau([X,Y]^*[X,Y]).
$$
The four characteristic coefficients are determined by $\operatorname{tr}XY$, $((\operatorname{tr}XY)^2-4P)/2$, $\operatorname{tr}(\operatorname{adj}Y\operatorname{adj}X)$ and $\det X\det Y$. The adjugates are polynomials of the individual matrices by Cayley–Hamilton. This is elementary Newton theory. What matters for acquisition is the **necessity** even with other pairs disclosed.

Fix five orthonormal simple bivectors $U_i$ in six real dimensions. Use both signs fairly on each with label probability $1/5$, trace-four shapes $I\pm\sqrt2 H(U_i)$ as in 179. This is a specific independently sampled population. Set $d_{ij}=|U_i\wedge U_j|$. Distinct pairs have constant separate correlations, since their functional calculi are two-dimensional and their trace inners vanish. By [16](../../support/codes/README.md) the block cosines are $\pm d$, so
$$
 P_{ij}=1+8d_{ij}^2,\quad C_{ij}=.14+2d_{ij}+2.72d_{ij}^2,\qquad
 L=.94+\frac2{25}\sum_{i<j}(2d_{ij}+2.72d_{ij}^2).
$$
Equal-label average cost is 4.14. Equality requires that all pairs meet, hence W. The **query model** here discloses none of the hidden orientations, just the above individual and separate data. One paid contact gives P for a chosen distinct pair. All decisions are deterministic, exact, worst case. Equivalent binary contacts in the native coordinate case are specified below.

## 2. A sharp missing-edge inequality

For k orthonormal simple bivectors in $\mathbb R^{k+1}$ with $k\ge5$ write $D=\sum_{i<j}d_{ij}^2$. Then
$$
 \boxed{D\ \ge\ \tfrac{k-1}{2}\max d_{ij}^2.}
$$
Let $P_i$ now denote the real rank-two plane projections and $T=\sum P_i$. One principal cosine of each pair is zero by orthogonality, and the other is $\sqrt{1-d_{ij}^2}$. Thus $2D=k(k+1)-\operatorname{tr}T^2$. In an eigenbasis of T let $p_{ab}=\sum_i |(U_i)_{ab}|^2$ for unordered coordinate pairs. By Bessel these are between zero and one. Their sum is k. Their vertex degrees are the eigenvalues of T by contraction.

Put $s=k-\|T\|$. When $s\le1$, at a maximum vertex the k incident weights are $1-u_j$ with sum of deficits s. The remaining edges have total s and degrees $v_j\le s$ of sum $2s$. Then
$$
 \operatorname{tr}T^2=(k-s)^2+\sum_j(1-u_j+v_j)^2
 \le(k-s)^2+k+2s+3s^2.
$$
Since $\|P_i+P_j\|=1+\sqrt{1-d_{ij}^2}$ by principal angles, $s\ge1-\sqrt{1-d_{ij}^2}$. Therefore $d_{ij}^2\le2s-s^2$ and $D\ge(k-1)s-2s^2$ suffices.

For $s\ge1$ consider the polytope of all such edge weights of total k with degrees at most $k-1$. Every vertex is integral. At most two degree constraints are tight since $3(k-1)>2k$. After fixing integral coordinates the remaining full-rank square constraint matrix can be taken from an all-ones row and at most two binary rows. Every nonzero minor is $\pm1$ (the three-row case is twice the area of a triangle in the unit square). Thus the solution is integral. The convex degree-square sum has a maximizer at a vertex. For an ordinary graph with k edges D in the degree formula counts disjoint edge pairs. If the maximum degree r is at least three, count each of the $k-r$ edges away from that vertex against at least $r-2$ incident edges. This gives at least $(k-r)(r-2)\ge k-3\ge(k-1)/2$. For degree at most two, the sum of degree squares is at most $4k$, also sufficient.

The constant is best possible. Take
$$
 U_1=(\cos t\,e_0+\sin t\,e_3)\wedge e_1,\quad
 U_2=(\cos t\,e_0-\sin t\,e_3)\wedge e_2,\quad
 U_j=e_0\wedge e_j\ (3\le j\le k).
$$
The only nonzero lengths for small positive t are $d_{12}=\sin(2t)$ and $d_{1j}=d_{2j}=\sin t$ for $j\ge4$. The ratio tends to $(k-1)/2$. For k=5 the finite coordinate examples below also attain it.

**Consequence.** Any nine readings decide W. They also bound the excess from below by the measured partial sum in §1 and from above by twice it, since the omitted length squared is at most the sum of the rest. Factor two is sharp. Eight cannot decide W even adaptively. Follow the all-zero answer path. Two omitted tests either share a vertex or are disjoint. The five coordinate edges
$$
 (12,13,14,15,23),\qquad (12,34,13,14,23)
$$
respectively have just two nonzero tests with those patterns. Relabel them onto the unasked tests. The entire transcript agrees with W.

## 3. Ten prices and a full-rank open set

Even if nine other readings are known exactly, one scalar can range continuously. Use
$$
 e_{12},\quad (\cos t\,e_1+\sin t\,e_4)\wedge e_3,\quad e_{25},e_{26},e_{56}.
$$
Only $d_{12}=\sin t$ changes for $0\le t\le\pi/2$. The others are zero or one. [Direct products](check.py) verify the characteristic polynomials on rational circle points.

More strongly, **all ten squared lengths vary independently on an open set**, still subject to orthogonality. Label the first five basis vectors modulo five and let $e_5$ be the sixth. Put $A_i=e_i\wedge(e_{i+1}+e_{i+2}+e_5)$, viewed as unnormalized skew matrices $xy^t-yx^t$, and $B_i=-A_i^2$. Divide by $\sqrt3$ and 3 respectively to get orthonormal bivectors and projections. At this point the ten trace overlaps of B are 4 or 7, so all lengths are interior. Rotate each plane independently. The differential of the ten trace products for A and ten for B, up to row scalings, has entries
$$
 [W_i,W_j]_{ab}(\delta_{ih}-\delta_{jh})
$$
for rotation ab on plane h and $W=A,B$. This follows by differentiating conjugation and cycling the trace. The columns in zero-based order h then lexicographic $a<b$ numbered
~~~
0 1 2 3 5 6 7 8 15 16 20 21 22 24 31 32 35 36 45 47
~~~
give determinant **396** in the indicated row order, verified by exact integer arithmetic and separate direct differentiation. The inverse function theorem lets all ten A inner products stay zero while the ten B overlaps vary independently. A decision tree stopping early on this input cannot distinguish a change in any unasked edge, which strictly changes the price. Ten are necessary and sufficient.

A finite binary alphabet at fixed depth cannot give exact continuous price. With independent rounding of d, worst-case additive precision $\epsilon$ in L costs order $\log(1/\epsilon)$ bits at fixed dimension by the Lipschitz formula and the interval example. Uniform absolute P rounding instead needs mesh of order $\epsilon^2$ near zero length since $d=\sqrt{(P-1)/8}$. This assumes a calibrated real measurement before encoding. No claim about noisy sample cost or noncommuting physical instruments follows.

## 4. Executing the finite force problem

[Six.obl](../balanced/Six.obl) starts with the eight supplied ports and comparison, performs the 112 successful productions and constructs the thirty oriented grades by otherness. The compiler reads the actual comparisons of the fifteen representatives. With the Pauli lift the disjoint bit $1-B$ is exactly $d^2$ for distinct edges. Thus one such charged comparison supplies the joint query **in this alphabet only**. Physical matrices and continuous readings remain additional premises.

The supplied cases for the closure pass are all ordered placements without replacement of five hidden distinct edges. Of 360,360 placements there are 508 distinct comparison rows. The compiler retains multiplicities, collapses rows that no allowed contact distinguishes and seeks the minimum repair of a collision on the target. [Panel.obl](Panel.obl) uses those rows to prove nine-contact coverage, refute full recovery, and exhibit failed force for both eight-contact orbits. Each judgment is reversed and must fail individually. There are 720 W placements. The native program does not infer that an actual bearer retained a label between contacts.

For both the star bit and price, the exact minimum worst-case adaptive depths on this binary bank are **9 and 10**. [Replay](panel.py) uses the recurrence on rows compatible with a partial word. Stop at a constant target, otherwise take one plus the minimum over unread positions of the maximum remaining depth on its nonempty branches. Induction on unread positions proves optimality. This is [§4.1](https://github.com/WILLxORxBILLY/obelisk-everything/blob/1aa2273bc7935746ea3e607b9fda0ea186966dda/algorithm-20261223/ALGORITHM.md#41-the-protocol) with a restricted contact library, explicit history cost and exact closure. With b contacts and N rows the straightforward cached search uses $O(bN3^b)$ work and $O(N+3^b)$ word storage with bit masks fitting words. Discovery also pays for enumeration and native preparation. A precomputed fixed panel uses nine or ten paid comparisons after access to the five retained grades. Unrestricted native comparison against other known probes, side information or free labels changes the problem.
