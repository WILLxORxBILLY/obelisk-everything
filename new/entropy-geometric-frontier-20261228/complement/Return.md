# The exact local continuation theorem

## A line test on the attained support

Use the [original signed product](Source.md) at fixed $k=4$ or $4/\sqrt3$. All products must fit $0<d\le r\le1$. A disk target with $d=0<r$ requires a **separate extension**, and we still demand positive intermediate contacts. Write $[P,Q]=de-xu-zv$ for the coefficient pairing and $U_P=r^2-d^2$. This pairing differs from the binary F18 pairing. Expansion gives
$$
 [K(P,Q),P]=[K(P,Q),Q]=0,\qquad U_{K(P,Q)}=k^2([P,Q]^2-U_P U_Q).
$$
Hence the attained contacts are precisely the jointly available pairs with positive oriented depth, nonnegative displayed defect and squared depth plus defect at most one. Availability includes any resource or history constraints.

Rotate the coordinate description so $B=(d,r,0)$, $t=d/r$, $w=\sqrt{1-t^2}$. Every positive cell perpendicular to $B$ is of the form
$$
 H=(u,tu,p),\qquad u>0,\quad w^2u^2\le p^2\le1-t^2u^2 .
$$
At each $u$ these two signed intervals are the whole perpendicular support in coefficient space. For $A=(e,x,z)$, $K(A,B)$ has $u=krz,\ p=kr(e-tx)$. On the other side $K(B,C)$ has $v=-krz_C,\ q=-kr(e_C-tx_C)$. Intersect with the intervals and with actual availability. For $H'=(v,tv,q)$ in those intervals,
$$
 K(H,H')=k(pv-uq)(t,1,0).
$$
Thus the raw scale returns **if and only if** $pv-uq=r/k$. Reversing the order changes its sign. The attainable right contacts for each left one lie on one explicit line. For a common right menu, two left contacts have the same equality answers to all challenges precisely when those intersections agree. Include refusal answers separately if required. When any successful choice will do, cases behind one label must have a common allowed action, tested again after applying it. Separate feasibility of both sides cannot settle this joint test.

## Minimum number of further crossings

Count proper crossing gates depending on the present expression, with already generated sides available. A single cross is perpendicular to its input. Hence return in one requires $U_B=0$. Conversely on the cone a single $K(A,B)=B$ needs exactly $z=1/k,\ e=x$. For example $e=x=1/k$ fits. Its radius is $\sqrt2/k$ and defect $1/k^2$. It is attainable in two generation levels. No leaf or first cross suffices since their defects are zero or at most $1/(4k^2)$ respectively. Opposite order requires the other sign of $z$.

Off the cone the sharp minimum is **two**, with one occurrence of $B$. For $K(K(A,B),C)=B$ the complete local test in addition to legal inputs and intermediate is
$$
 [B,C]=0,\qquad k^2[A,C]=1 .
$$
Indeed the result is perpendicular to $C$. Substituting $C=(v,tv,q)$ into the line test then proves both directions.

For every $0<d\le r\le1$ the following construction works in the real generated bank. It also works on the extended disk. Set
$$
 a=1/(2k),\quad h=a/(2k),\quad y=\sqrt{1-h^2},
$$
$$
 A=(ay,-ah,ay),\quad C=(v,tv,-v),\quad v=\frac1{k^2a(2y+th)} .
$$
$A$ is a first cross with radius $a$ and the exact first-shell slope $y$. The first contact has $u=ry/2,\ p=r(y+th)/2$. It is positive and exterior for $t>0$, on the cone for $t=0$, and capped since $t^2y^2+(y+th)^2\le1+(1+1/16)^2<4$. For $C$ the defect is $t^2v^2$ and squared radius at most $2/(k^2 y^2)<1-1/(4k^2)$. It therefore fits the [two-level inverse](../native/README.md#recovering-the-frontier). The pairing equalities follow by substitution. This proves generation without division of a constructed output by its length. Both depths are below the unit leaf depth. If either also has to be below $d$, impose that extra inequality on the line test.

## The original double use has a genuine threshold

Restrict to $K(K(A,B),K(B,C))=-k^3\det(A,B,C)B$. Both branches use the same $B$. Put
$$
 c=\frac{2t}{1+\sqrt{1+8t^2}},\qquad
 F(t)=2\sqrt{1-c^2}(1+tc),\qquad r_0(t)=\frac1{k^3 F(t)} .
$$
**Theorem.** Given arbitrary real unit-rim preparations and joint use of the specified sides, the double use can return the exact coefficient if and only if $r\ge r_0(t)$. The sides can always be made at level zero or one. No deeper generation can lower this threshold.

**Necessity.** Positive first depths give $z_A>0,\ z_C<0$. Put $z_A=\sin a,\ -z_C=\sin b$ for $a,b\in(0,\pi/2]$. Since $e_A,e_C\le1$ and $x_A\ge-\cos a,\ x_C\ge-\cos b$, the multiplier is bounded above by
$$
 k^3r(\sin a+\sin b+t\sin(a+b)).
$$
At fixed sum the first two terms are largest at equality. Maximizing $2\sin a(1+t\cos a)$ gives $\cos a+t(2\cos^2 a-1)=0$, whence $c\in[0,1/2]$.

**Exact level-zero test.** For two unit sides let their actual angles be $a,-b$ around the axis, $0<a,b<\pi$. Each first radius obeys $(kr)^2(1+t^2-2t\cos a)\le1$ and likewise for $b$. The exterior square divided by $(kr)^2$ is $(t-\cos a)^2$. The allowed angles form an initial interval. For $t>0$ its supremum $\beta$ is $\arccos((1+t^2-(kr)^{-2})/(2t))$ clipping the argument to $[-1,1]$. For $t=0$ put $\beta=\pi$ if $kr\le1$, zero otherwise. Zero denotes empty. The largest multiplier, zero by convention for empty, is
$$
 k^3 r\,2\sin b_*(1-t\cos b_*),\qquad b_*=\min\{\beta,\arccos(-c)\}.
$$
Indeed the asymmetric objective is $\sin a+\sin b-t\sin(a+b)$, so the midpoint argument applies and the derivative changes sign at $\arccos(-c)$. Continuity from zero supplies exact equality whenever the maximum is at least one. At $t=r=1$ this recovers the sharp archived obstruction $\sqrt{1-1/(4k^2)}<1$.

**One-level construction.** If the threshold holds but the leaf test fails, $kr(1+t)>1$, since otherwise the whole angular range fits. Thus $r>1/(2k)$. For $0<a\le1$ use
$$
 h=a/(2k),\quad y=\sqrt{1-h^2},\qquad A,C=(ay,-ah,\pm ay).
$$
Each is an actual first product of unit leaves at separation $2\arcsin h$ with bisector the indicated direction. Choose $a$ by
$$
 2 k^3 r a^2 y(y+th)=1 .
$$
The left side increases from zero to at least $k^2(1-1/(4k^2))>1$. Both $a^2(1-h^2)$ and $a^3y$ increase by differentiation. The unique root is strictly interior. At it both squared intermediate radii equal
$$
 \frac{r}{2k}\left(\frac{y+th}{y}+\frac{t^2y}{y+th}\right)
 \le\frac{2+1/\sqrt{4k^2-1}}{2k}<1.
$$
Their exterior test follows from $y+th\ge y$. The line test gives the required return. This proves optimal maximum generation level of the auxiliary inputs. It uses an algebraic root to **choose real leaves**, with no assertion of a native selector acquiring them.

At zero slope $r_0=1/(2k^3)$ and on the cone $r_0=2/(3\sqrt3 k^3)$. Below the threshold, two contacts with a single use remain possible while double use fails. A small coefficient is not interchangeable with a large coefficient on the same ray.

## A single comparison of the two return experiments

The relation between the wirings is exact. Expansion gives
$$
 K(K(A,B),H)=k^2\big([A,H]B-[B,H]A\big).
$$
Thus the same **one-use** repair has to lie on $B^\perp$ and on the affine plane $[A,H]=1/k^2$. Double use adds exactly the obligation to **generate H through B itself**. Since $K(B,\cdot)$ has image $B^\perp$ and kernel the line of B, every algebraic solution H lifts to a whole line of candidate inputs $C_0+\lambda B$. The linear facts follow by the ordinary three minor equations for proportionality and rank two. What can fail is intersection with the actual jointly usable menu, including its cap, construction history and depth. This obstruction applies at every bank size. In the disk example it is exactly the two depth inequalities of [the price theorem](Depth.md).

For fixed A and H with the correct pairing, the one-use operation is a projection onto $H^\perp$ along A. It preserves every admitted target in that plane. For fixed A and C put $\ell(B)=k^2[A,K(B,C)]$. The double-use map is $B\mapsto\ell(B)B$. It preserves every legal target on $\ell(B)=1$ with legal intermediates. In particular no fixed pair can serve two different positive scales on the same ray. On a finite list of $m$ such scales with an available repair at each, a record controlling one fixed double pair per answer requires exactly $m$ classes, attained by remembering the scale index. This is a cover lower bound even with many possible actions per scale. A single-use pair that works at the largest scale works at every smaller positive scale, provided the same sides are available. The first intermediate just shrinks by the same factor.

## Does the repair preserve the input?

For a fixed applied pair and retention of the result alone, the one-use projection identifies exactly those inputs differing by a multiple of A. A reversible implementation on a finite admitted domain must additionally separate each such fibre. A hidden alphabet of size the largest fibre is necessary and sufficient for an injective encoding, by distinct local indices. This is a capacity statement. It produces no allowed inverse word.

The double map, in contrast, is injective wherever both initial and final depths are positive. For output Y one has $\ell(Y)=\ell(B)^2$ and the positive root recovers the multiplier uniquely. The paired intermediate map also separates inputs, since independent A and C have disjoint kernel lines apart from zero. Dependence of A and C would make the multiplier zero. These inverses are mathematical tests only. No square-root gate or copying step is granted. A varying chosen action has to be included in the joint test. A key that identifies the action can carry information itself.

On a fixed finite invariant population an injective total map permutes it. On every cycle of this fixed double map the multiplier squares at each step. Positivity then forces multiplier one at every point. Thus **finite recurrence for a single fixed pair is equivalent to pointwise exact return** under the positive legal tests. This is the finite permutation boundary of Algorithm 1.13. A varying sequence of contacts is a different action. No common positive inner product is needed for the calculation.
